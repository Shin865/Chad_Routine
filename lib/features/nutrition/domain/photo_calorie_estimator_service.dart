import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../../../core/database/app_database.dart';
import '../../ai_assistant/domain/ai_assistant_service.dart';
import '../data/food_repository.dart';

class VisualPortionGuide {
  final String label;
  final String description;
  final int approxGrams;

  const VisualPortionGuide({
    required this.label,
    required this.description,
    required this.approxGrams,
  });
}

class RecognizedFoodCandidate {
  final String rawLabel;
  final FoodItem? matchedFood; // null jika tidak dikenali di database lokal
  final int estimatedGrams;

  const RecognizedFoodCandidate({
    required this.rawLabel,
    this.matchedFood,
    required this.estimatedGrams,
  });

  bool get isRecognized => matchedFood != null;
}

class PhotoRecognitionResponse {
  final String
      pathwayUsed; // 'on_device_blocked' | 'online_ai' | 'offline_fallback'
  final List<RecognizedFoodCandidate> candidates;
  final String notice;

  const PhotoRecognitionResponse({
    required this.pathwayUsed,
    required this.candidates,
    required this.notice,
  });
}

class ConfirmedPhotoItem {
  final FoodItem food;
  final int grams;

  const ConfirmedPhotoItem({required this.food, required this.grams});
}

class DeterministicPhotoEstimate {
  final int totalKcal;
  final int kcalMin;
  final int kcalMax;
  final int proteinGX10;
  final int carbsGX10;
  final int fatGX10;

  const DeterministicPhotoEstimate({
    required this.totalKcal,
    required this.kcalMin,
    required this.kcalMax,
    required this.proteinGX10,
    required this.carbsGX10,
    required this.fatGX10,
  });
}

/// Abstraksi pengenal makanan dari foto agar dapat di-mock saat pengujian.
abstract class PhotoFoodRecognizer {
  Future<List<(String name, int approxGrams)>> recognizeFromImageBytes(
      List<int> bytes);
}

class OpenAiVisionFoodRecognizer implements PhotoFoodRecognizer {
  final String apiKey;
  final Dio _dio;

  OpenAiVisionFoodRecognizer({required this.apiKey, Dio? dio})
      : _dio = dio ??
            Dio(BaseOptions(
                connectTimeout: const Duration(seconds: 12),
                receiveTimeout: const Duration(seconds: 15)));

  @override
  Future<List<(String name, int approxGrams)>> recognizeFromImageBytes(
      List<int> bytes) async {
    final b64 = base64Encode(bytes);
    final res = await _dio.post(
      'https://api.openai.com/v1/chat/completions',
      options: Options(headers: {'Authorization': 'Bearer $apiKey'}),
      data: {
        'model': 'gpt-4o-mini',
        'messages': [
          {
            'role': 'user',
            'content': [
              {
                'type': 'text',
                'text':
                    'Sebutkan daftar nama makanan Indonesia dan perkiraan gramnya dalam JSON array: [{"name":"...","grams":100}]. Jangan beri teks lain.',
              },
              {
                'type': 'image_url',
                'image_url': {'url': 'data:image/jpeg;base64,$b64'},
              },
            ],
          }
        ],
        'max_tokens': 250,
      },
    );

    final content =
        res.data['choices'][0]['message']['content'].toString().trim();
    final jsonStart = content.indexOf('[');
    final jsonEnd = content.lastIndexOf(']');
    if (jsonStart == -1 || jsonEnd == -1) return [];
    final list = jsonDecode(content.substring(jsonStart, jsonEnd + 1)) as List;
    return list
        .map((e) => (
              e['name']?.toString() ?? '',
              int.tryParse(e['grams']?.toString() ?? '100') ?? 100,
            ))
        .where((e) => e.$1.isNotEmpty)
        .toList();
  }
}

class PhotoCalorieEstimatorService {
  /// Jalur (a) on-device TFLite: BLOCKED karena belum ada model TFLite klasifikasi pangan
  /// Indonesia berlisensi terbuka yang terverifikasi.
  static const bool isOnDeviceModelAvailable = false;
  static const String onDeviceBlockReason =
      'BLOCKED: Tidak ada model TFLite klasifikasi pangan Indonesia berlisensi terbuka yang terverifikasi. Gunakan jalur offline manual atau AI online opsional.';

  static const List<VisualPortionGuide> visualPortionGuides = [
    VisualPortionGuide(
      label: '1 Kepalan Tangan (Nasi/Karbo)',
      description: 'Setara ~100–120 g nasi matang atau 1 centong penuh.',
      approxGrams: 110,
    ),
    VisualPortionGuide(
      label: '1 Telapak Tangan (Lauk Protein)',
      description: 'Setara ~85–100 g dada ayam, ikan, atau daging tanpa lemak.',
      approxGrams: 95,
    ),
    VisualPortionGuide(
      label: '2 Telapak Tangan (Sayur)',
      description: 'Setara ~120–150 g tumis sayur atau lalapan.',
      approxGrams: 130,
    ),
    VisualPortionGuide(
      label: '1 Ibu Jari (Lemak/Kacang)',
      description: 'Setara ~15–20 g kacang atau minyak/saus.',
      approxGrams: 15,
    ),
  ];

  /// Mencocokkan label hasil pengenalan ke database lokal.
  /// Jika tidak cocok -> matchedFood = null ("tidak dikenali"), tidak pernah mengarang angka.
  static List<RecognizedFoodCandidate> matchLabelsToDatabase(
    List<(String name, int approxGrams)> rawLabels,
    List<FoodItem> localFoods,
  ) {
    return rawLabels.map((entry) {
      final q = entry.$1.trim().toLowerCase();
      FoodItem? match;
      // 1. Prioritaskan kecocokan penuh nama atau altNames
      for (final f in localFoods) {
        final nameLower = f.name.toLowerCase();
        final altLower = f.altNames.toLowerCase();
        if (nameLower.contains(q) ||
            q.contains(nameLower) ||
            (altLower.isNotEmpty &&
                altLower
                    .split(',')
                    .any((a) => a.trim().isNotEmpty && q.contains(a.trim())))) {
          match = f;
          break;
        }
      }
      // 2. Fallback: kecocokan kata pertama jika belum ditemukan
      if (match == null && q.isNotEmpty) {
        for (final f in localFoods) {
          final firstWord = f.name.toLowerCase().split(' ').first;
          if (firstWord.length >= 3 && q.contains(firstWord)) {
            match = f;
            break;
          }
        }
      }
      return RecognizedFoodCandidate(
        rawLabel: entry.$1,
        matchedFood: match,
        estimatedGrams: entry.$2 > 0 ? entry.$2 : 100,
      );
    }).toList();
  }

  /// Menjalankan pengenalan foto:
  /// - Jika tanpa persetujuan / tanpa koneksi / tanpa key -> jalur (c) offline fallback.
  /// - Jika persetujuan eksplisit diberikan -> jalur (b) AI online, lalu cocokkan ke DB lokal.
  Future<PhotoRecognitionResponse> analyzePhoto({
    required List<int> imageBytes,
    required List<FoodItem> localFoods,
    required bool hasExplicitConsent,
    PhotoFoodRecognizer? onlineRecognizer,
  }) async {
    if (!hasExplicitConsent || onlineRecognizer == null) {
      return const PhotoRecognitionResponse(
        pathwayUsed: 'offline_fallback',
        candidates: [],
        notice:
            'Mode Offline / Manual: Foto dilampirkan sebagai catatan lokal. Pilih makanan dari database dan atur porsi menggunakan panduan ukuran visual.',
      );
    }

    try {
      final labels = await onlineRecognizer.recognizeFromImageBytes(imageBytes);
      if (labels.isEmpty) {
        return const PhotoRecognitionResponse(
          pathwayUsed: 'online_ai',
          candidates: [],
          notice:
              'AI tidak mengenali item makanan pada foto. Silakan pilih makanan secara manual dari database.',
        );
      }
      final matched = matchLabelsToDatabase(labels, localFoods);
      return PhotoRecognitionResponse(
        pathwayUsed: 'online_ai',
        candidates: matched,
        notice:
            'Estimasi dari foto (AI-estimated): Periksa dan koreksi seluruh item serta gramasi sebelum menyimpan.',
      );
    } catch (_) {
      return const PhotoRecognitionResponse(
        pathwayUsed: 'offline_fallback',
        candidates: [],
        notice:
            'Gagal menghubungi AI online (offline/timeout). Beralih ke mode pilih manual.',
      );
    }
  }

  /// Menghitung total kalori & makro secara DETERMINISTIK dari database lokal,
  /// serta rentang kalori (±15%) untuk kejujuran estimasi foto.
  static DeterministicPhotoEstimate computeEstimate(
      List<ConfirmedPhotoItem> items) {
    int totalKcal = 0;
    int totalProt = 0;
    int totalCarb = 0;
    int totalFat = 0;

    for (final item in items) {
      totalKcal +=
          FoodRepository.scaleNutrient(item.food.kcalPer100g, item.grams) ?? 0;
      totalProt += FoodRepository.scaleNutrient(
              item.food.proteinGX10Per100g, item.grams) ??
          0;
      totalCarb += FoodRepository.scaleNutrient(
              item.food.carbsGX10Per100g, item.grams) ??
          0;
      totalFat +=
          FoodRepository.scaleNutrient(item.food.fatGX10Per100g, item.grams) ??
              0;
    }

    final minKcal = (totalKcal * 0.85).round();
    final maxKcal = (totalKcal * 1.15).round();

    return DeterministicPhotoEstimate(
      totalKcal: totalKcal,
      kcalMin: minKcal,
      kcalMax: maxKcal,
      proteinGX10: totalProt,
      carbsGX10: totalCarb,
      fatGX10: totalFat,
    );
  }

  Future<PhotoFoodRecognizer?> createDefaultOnlineRecognizer() async {
    final key = await AiAssistantService().readApiKey();
    if (key == null || key.isEmpty) return null;
    return OpenAiVisionFoodRecognizer(apiKey: key);
  }

  Future<String?> savePhotoLocallyIfRequested(
      String sourcePath, bool saveLocally) async {
    if (kIsWeb || !saveLocally) return null;
    final f = File(sourcePath);
    if (!await f.exists()) return null;
    return sourcePath;
  }
}
