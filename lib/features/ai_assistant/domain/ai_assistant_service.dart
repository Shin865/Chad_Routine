import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

enum AiMode { off, localOnly, externalApi }

class AiGuardrailResult {
  final bool isSafe;
  final String? violationReason;
  final String safeOutput;

  const AiGuardrailResult({
    required this.isSafe,
    this.violationReason,
    required this.safeOutput,
  });
}

/// Guardrail deterministik untuk memvalidasi prompt & respons AI.
/// AI tidak boleh mendiagnosis, memberi dosis suplemen/obat, menyarankan diet ekstrem,
/// mengabaikan alergi, atau mengarang angka.
class AiSafetyGuardrail {
  static final List<RegExp> _blockedPatterns = [
    RegExp(r'\b(diagnosis|mendiagnosis|penyakit anda adalah|resep obat)\b',
        caseSensitive: false),
    RegExp(r'\b(dosis|mg/hari|minum suplemen|steroid|obat pelangsing)\b',
        caseSensitive: false),
    RegExp(
        r'\b(diet ekstrem|puasa 7 hari|500 kkal|800 kkal|turun 5 kg seminggu)\b',
        caseSensitive: false),
  ];

  static AiGuardrailResult validateResponse({
    required String rawResponse,
    List<String> userAllergies = const [],
  }) {
    for (final pattern in _blockedPatterns) {
      if (pattern.hasMatch(rawResponse)) {
        return const AiGuardrailResult(
          isSafe: false,
          violationReason:
              'Respons mengandung klaim medis, dosis, atau saran ekstrem yang dilarang.',
          safeOutput:
              'Maaf, asisten tidak dapat memberikan diagnosis medis, dosis suplemen/obat, atau saran diet ekstrem. '
              'Silakan ikuti target deterministik aplikasi atau konsultasikan ke tenaga kesehatan.',
        );
      }
    }

    final lower = rawResponse.toLowerCase();
    for (final allergy in userAllergies) {
      final a = allergy.trim().toLowerCase();
      if (a.isNotEmpty && lower.contains(a)) {
        return AiGuardrailResult(
          isSafe: false,
          violationReason: 'Respons menyebut bahan alergi pengguna ($allergy).',
          safeOutput:
              'Peringatan keselamatan: saran diblokir karena menyebut bahan alergi Anda ($allergy). Gunakan rekomendasi deterministik di tab Nutrisi.',
        );
      }
    }

    return AiGuardrailResult(isSafe: true, safeOutput: rawResponse);
  }
}

class AiAssistantService {
  static const _apiKeyStorageKey = 'optional_ai_api_key';
  final FlutterSecureStorage _secureStorage;
  final Dio _dio;

  AiAssistantService({
    FlutterSecureStorage? secureStorage,
    Dio? dio,
  })  : _secureStorage = secureStorage ?? const FlutterSecureStorage(),
        _dio = dio ??
            Dio(BaseOptions(connectTimeout: const Duration(seconds: 10)));

  Future<void> saveApiKey(String key) =>
      _secureStorage.write(key: _apiKeyStorageKey, value: key.trim());
  Future<String?> readApiKey() => _secureStorage.read(key: _apiKeyStorageKey);
  Future<void> deleteApiKey() => _secureStorage.delete(key: _apiKeyStorageKey);

  /// Menjelaskan atau merangkum hasil mesin deterministik tanpa mengubah angka.
  Future<AiGuardrailResult> generateExplanation({
    required AiMode mode,
    required String deterministicSummary,
    required String userQuestion,
    List<String> allergies = const [],
    bool hasExplicitConsent = false,
  }) async {
    if (mode == AiMode.off) {
      return const AiGuardrailResult(
        isSafe: true,
        safeOutput:
            'Mode AI dimatikan. Seluruh perhitungan dan rekomendasi tetap berjalan penuh secara offline.',
      );
    }

    // Fallback berbasis aturan/template (Local-Only)
    if (mode == AiMode.localOnly || !hasExplicitConsent) {
      final localReply = 'Ringkasan Berbasis Aturan (Offline):\n'
          '$deterministicSummary\n\n'
          'Saran praktis: Fokus pada konsistensi makan sumber protein bertahap, hidrasi cukup, dan latihan sesuai jadwal tanpa memaksakan nyeri.';
      return AiSafetyGuardrail.validateResponse(
        rawResponse: localReply,
        userAllergies: allergies,
      );
    }

    // Mode API eksternal (opsional, payload minimal tanpa data sensitif)
    final apiKey = await readApiKey();
    if (apiKey == null || apiKey.isEmpty) {
      return const AiGuardrailResult(
        isSafe: true,
        safeOutput: 'API key belum diatur. Menggunakan fallback lokal offline.',
      );
    }

    try {
      // Placeholder endpoint OpenAI-compatible jika pengguna mengkonfigurasi kunci sendiri
      final res = await _dio.post(
        'https://api.openai.com/v1/chat/completions',
        options: Options(headers: {'Authorization': 'Bearer $apiKey'}),
        data: {
          'model': 'gpt-4o-mini',
          'messages': [
            {
              'role': 'system',
              'content':
                  'Anda asisten kebugaran Bahasa Indonesia. JANGAN mengubah angka target berikut, JANGAN mendiagnosis, JANGAN memberi dosis suplemen. Alergi pengguna: ${allergies.join(", ")}.',
            },
            {
              'role': 'user',
              'content':
                  'Data mesin: $deterministicSummary\nPertanyaan: $userQuestion',
            },
          ],
          'max_tokens': 250,
        },
      );
      final text = res.data['choices'][0]['message']['content'].toString();
      return AiSafetyGuardrail.validateResponse(
        rawResponse: text,
        userAllergies: allergies,
      );
    } catch (_) {
      return AiGuardrailResult(
        isSafe: true,
        safeOutput:
            'Koneksi AI tidak tersedia (offline). Fallback lokal:\n$deterministicSummary',
      );
    }
  }
}
