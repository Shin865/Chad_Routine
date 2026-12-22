import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';
import '../../../core/utils/formatters.dart';
import 'routine_notification_scheduler.dart';

class WorkdayModeInfo {
  final String key;
  final String label;
  final String tip;
  final String microActivity;

  const WorkdayModeInfo({
    required this.key,
    required this.label,
    required this.tip,
    required this.microActivity,
  });
}

class RoutineAlternative {
  final String title;
  final String category;
  final int durationMinutes;
  final String description;
  final String purpose;

  const RoutineAlternative({
    required this.title,
    required this.category,
    required this.durationMinutes,
    required this.description,
    required this.purpose,
  });
}

class SkipRuleAdvice {
  final String advice;
  final bool shouldExcludePainArea;
  final bool shouldLowerIntensity;
  final bool shouldSuggestShortVersion;
  final bool shouldShowProfessionalReferral;
  final bool repeatedPatternDetected;

  const SkipRuleAdvice({
    required this.advice,
    this.shouldExcludePainArea = false,
    this.shouldLowerIntensity = false,
    this.shouldSuggestShortVersion = false,
    this.shouldShowProfessionalReferral = false,
    this.repeatedPatternDetected = false,
  });
}

class RoutineRepository {
  final AppDatabase _db;
  final RoutineNotificationScheduler? _scheduler;
  RoutineRepository(this._db, [this._scheduler]);

  Future<void> _syncById(int id) async {
    if (_scheduler == null) return;
    final row = await (_db.select(_db.dailyRoutines)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (row != null) {
      await _scheduler.syncSingleRoutine(row);
    }
  }

  static const List<String> skipReasons = [
    'Sibuk/lembur',
    'Lelah',
    'Kurang tidur',
    'Sakit/tidak enak badan',
    'Nyeri/cedera',
    'Tidak ada alat/tempat',
    'Tidak nafsu makan/sudah kenyang',
    'Sudah makan di tempat lain',
    'Cuaca/transportasi',
    'Lupa',
    'Lainnya',
  ];

  static const List<WorkdayModeInfo> workdayModes = [
    WorkdayModeInfo(
      key: 'normal',
      label: 'Hari normal',
      tip: 'Jadwal makan teratur 3x utama ditambah snack protein bila perlu.',
      microActivity: 'Peregangan bahu dan jalan santai 5 menit tiap 2 jam.',
    ),
    WorkdayModeInfo(
      key: 'office',
      label: 'Kantor / WFO',
      tip:
          'Siapkan bekal atau pilih lauk protein kantin (ayam panggang, telur, tempe).',
      microActivity:
          'Jalan tangga 5 menit atau mobilitas punggung atas di kursi (3–5 mnt).',
    ),
    WorkdayModeInfo(
      key: 'field',
      label: 'Lapangan',
      tip:
          'Bawa botol air minum dan snack praktis (telur rebus, kacang, pisang).',
      microActivity: 'Hidrasi ekstra dan peregangan betis setelah berkendara.',
    ),
    WorkdayModeInfo(
      key: 'wfh',
      label: 'WFH',
      tip: 'Manfaatkan dapur rumah untuk masakan sederhana tinggi protein.',
      microActivity: 'Gerak 5 menit (squat dan push-up dinding) di sela rapat.',
    ),
    WorkdayModeInfo(
      key: 'shift',
      label: 'Kerja shift',
      tip: 'Geser jendela makan mengikuti jam bangun tanpa menggandakan porsi.',
      microActivity:
          'Jalan ringan 5 menit saat pergantian jam kerja; jaga jadwal tidur.',
    ),
    WorkdayModeInfo(
      key: 'overtime',
      label: 'Lembur',
      tip:
          'Pilih makan malam ringan tinggi protein agar tidur tidak terganggu.',
      microActivity: 'Peregangan leher dan pergelangan tangan 3 menit.',
    ),
    WorkdayModeInfo(
      key: 'travel',
      label: 'Perjalanan',
      tip:
          'Prioritaskan makanan kemasan aman atau warung sederhana dan air mineral.',
      microActivity: 'Jalan kaki 10 menit saat transit atau tiba di tujuan.',
    ),
    WorkdayModeInfo(
      key: 'limited_time',
      label: 'Waktu terbatas',
      tip: 'Gunakan opsi tanpa masak dan sesi latihan ringkas 20 menit.',
      microActivity: '3 menit mobilitas penuh sebelum mandi.',
    ),
    WorkdayModeInfo(
      key: 'fasting',
      label: 'Puasa / Ramadan',
      tip:
          'Bagi asupan di Sahur (protein + serat + air) dan Berbuka (bertahap).',
      microActivity:
          'Latihan kekuatan ringan menjelang berbuka atau 1–2 jam setelahnya.',
    ),
    WorkdayModeInfo(
      key: 'holiday',
      label: 'Hari libur',
      tip:
          'Pertahankan jam makan utama dan nikmati aktivitas fisik luar ruang.',
      microActivity: 'Jalan pagi santai 20–30 menit bersama keluarga.',
    ),
  ];

  static WorkdayModeInfo infoFor(String key) {
    return workdayModes.firstWhere(
      (m) => m.key == key,
      orElse: () => workdayModes.first,
    );
  }

  /// Alternatif pengganti sekategori dengan deskripsi konkret dan durasi.
  static List<RoutineAlternative> alternativesFor(
    DailyRoutine routine, {
    String workdayMode = 'normal',
    String? painArea,
  }) {
    final cat = routine.category;
    if (cat == 'workout' || cat == 'move') {
      final list = <RoutineAlternative>[
        const RoutineAlternative(
          title: 'Latihan Rumah Ringkas 20 Menit',
          category: 'workout',
          durationMinutes: 20,
          description:
              'Lakukan 2 set masing-masing: Squat 10 rep, Incline Push-Up 10 rep, dan Plank 25 detik.',
          purpose:
              'Menjaga stimulasi otot pemula saat waktu atau alat terbatas.',
        ),
        const RoutineAlternative(
          title: 'Jalan Cepat 20 Menit',
          category: 'move',
          durationMinutes: 20,
          description:
              'Berjalan dengan tempo cepat di luar ruang atau koridor sambil menjaga postur tegak.',
          purpose:
              'Menambah menit aktivitas aerobik mingguan tanpa membebani sendi.',
        ),
        const RoutineAlternative(
          title: 'Peregangan & Mobilitas 10 Menit',
          category: 'recovery',
          durationMinutes: 10,
          description:
              'Putar bahu 10x, regangkan dada di kusen pintu 30 detik, dan peregangan pinggul 30 detik per sisi.',
          purpose: 'Mengurangi kekakuan otot saat jadwal padat atau pemulihan.',
        ),
        const RoutineAlternative(
          title: 'Latihan Gym Full Body 45 Menit',
          category: 'workout',
          durationMinutes: 45,
          description:
              'Jalankan 3 gerakan majemuk (Chest Press, Row, Squat) masing-masing 3 set × 8–10 rep.',
          purpose: 'Stimulasi hipertrofi menyeluruh dengan beban terukur.',
        ),
      ];
      if (painArea != null && painArea.trim().isNotEmpty) {
        return list
            .where((a) => !a.title.toLowerCase().contains('gym'))
            .toList();
      }
      return list;
    }

    if (cat == 'hydration') {
      return const [
        RoutineAlternative(
          title: 'Minum 1 Gelas Air + Peregangan 2 Menit',
          category: 'hydration',
          durationMinutes: 5,
          description:
              'Minum 250 ml air putih suhu ruang, lalu berdiri dan regangkan bahu serta leher selama 2 menit.',
          purpose: 'Memenuhi target hidrasi dan memutus duduk terlalu lama.',
        ),
        RoutineAlternative(
          title: 'Minum 1 Botol Kecil (500 ml) Bertahap',
          category: 'hydration',
          durationMinutes: 5,
          description:
              'Siapkan botol 500 ml di meja kerja dan habiskan dalam 60 menit ke depan.',
          purpose: 'Mengejar hidrasi kerja lapangan atau lembur.',
        ),
      ];
    }

    if (cat == 'meal') {
      return const [
        RoutineAlternative(
          title: 'Bekal Praktis Tinggi Protein',
          category: 'meal',
          durationMinutes: 15,
          description:
              'Siapkan nasi 1 centong (100 g), 2 butir telur rebus atau 100 g dada ayam, dan sayur tumis.',
          purpose:
              'Mencukupi kebutuhan protein tanpa ketergantungan makanan cepat saji.',
        ),
        RoutineAlternative(
          title: 'Menu Kantin / Warung Seimbang',
          category: 'meal',
          durationMinutes: 20,
          description:
              'Pilih 1 porsi nasi secukupnya, 1 lauk protein panggang/rebus (ayam/ikan/tempe), dan 1 porsi sayur kuah.',
          purpose: 'Opsi realistis saat di kantor atau perjalanan.',
        ),
      ];
    }

    return const [
      RoutineAlternative(
        title: 'Pemulihan Napas & Tidur Lebih Awal',
        category: 'recovery',
        durationMinutes: 15,
        description:
            'Matikan layar 20 menit sebelum tidur, tarik napas 4 detik dan hembuskan 6 detik sebanyak 8 siklus.',
        purpose: 'Memperbaiki kualitas tidur untuk pemulihan otot.',
      ),
    ];
  }

  Stream<List<DailyRoutine>> watchRoutinesForDate(String dateKey) {
    return (_db.select(_db.dailyRoutines)
          ..where((t) => t.dateKey.equals(dateKey))
          ..orderBy([(t) => OrderingTerm.asc(t.scheduledTime)]))
        .watch();
  }

  Future<void> ensureDefaultRoutineForDate(
      String dateKey, String workdayMode) async {
    final existing = await (_db.select(_db.dailyRoutines)
          ..where((t) => t.dateKey.equals(dateKey)))
        .get();
    if (existing.isNotEmpty) return;

    // Cek apakah pengguna menyimpan template kustom untuk mode ini
    final tpl = await (_db.select(_db.routineTemplates)
          ..where((t) => t.workdayMode.equals(workdayMode))
          ..limit(1))
        .getSingleOrNull();

    if (tpl != null) {
      final list = jsonDecode(tpl.itemsJson) as List;
      for (final raw in list) {
        final m = raw as Map<String, dynamic>;
        await _db.into(_db.dailyRoutines).insert(
              DailyRoutinesCompanion.insert(
                dateKey: dateKey,
                title: m['title'] ?? 'Kegiatan',
                category: m['category'] ?? 'move',
                scheduledTime: m['scheduledTime'] ?? '08:00',
                durationMinutes: Value(m['durationMinutes'] ?? 15),
                description: Value(m['description'] ?? ''),
                purpose: Value(m['purpose'] ?? ''),
                recordedOutcome: Value(m['recordedOutcome'] ?? ''),
                workdayMode: Value(workdayMode),
              ),
            );
      }
      return;
    }

    final items = workdayMode == 'fasting'
        ? [
            (
              'Bangun & Sahur Seimbang',
              'meal',
              '04:15',
              30,
              'Minum 500 ml air putih bertahap, lalu makan 1 porsi karbo kompleks + 1 porsi protein + sayur.',
              'Menjaga energi dan hidrasi selama berpuasa.',
              'Porsi makan sahur & ml air tercatat',
            ),
            (
              'Gerak Ringan Kantor / Rumah',
              'work_activity',
              '12:30',
              5,
              'Berdiri dari kursi, putar bahu 10x, dan jalan santai 5 menit tanpa terengah.',
              'Mengurangi kaku punggung selama jam kerja.',
              'Durasi gerak 5 menit',
            ),
            (
              'Berbuka Bertahap & Hidrasi',
              'meal',
              '18:05',
              25,
              'Mulai dengan 1 gelas air (250 ml) dan buah secukupnya, lanjutkan makan utama tinggi protein.',
              'Mengembalikan cairan tubuh tanpa membebani lambung.',
              'Entri makan berbuka tercatat',
            ),
            (
              'Latihan Kekuatan / Jalan',
              'workout',
              '19:45',
              35,
              'Jalankan sesi Full Body A/B dengan beban nyaman atau jalan cepat 25 menit.',
              'Menjaga massa otot selama bulan puasa.',
              'Set, repetisi, dan RPE tercatat',
            ),
            (
              'Persiapan Tidur Cukup',
              'sleep',
              '22:00',
              15,
              'Matikan layar 15 menit sebelum tidur dan siapkan air minum untuk sahur.',
              'Mendukung pemulihan otot dan hormon.',
              'Jam tidur & kualitas tercatat',
            ),
          ]
        : [
            (
              'Bangun, Air Putih & Peregangan',
              'wake',
              '06:30',
              10,
              'Minum 1 gelas air (250 ml), lalu peregangan leher dan bahu 2 menit.',
              'Mengaktifkan hidrasi pagi dan melancarkan aliran darah.',
              '250 ml air pagi tercatat',
            ),
            (
              'Sarapan Tinggi Protein',
              'meal',
              '07:15',
              20,
              'Konsumsi 1 porsi karbohidrat (nasi/oat) + 1 sumber protein (telur/ayam/tempe) + buah/sayur.',
              'Memenuhi awal target protein harian.',
              'Entri sarapan di Food Diary',
            ),
            (
              'Mikro-Aktivitas Kerja',
              'work_activity',
              '10:30',
              5,
              'Berdiri dari meja kerja, lakukan peregangan dada dan jalan kaki 5 menit.',
              'Memutus duduk terlalu lama saat bekerja.',
              '5 menit aktivitas kerja',
            ),
            (
              'Makan Siang Seimbang',
              'meal',
              '12:30',
              30,
              'Pilih 1 centong nasi, 100 g lauk protein tanpa goreng berlebihan, dan 1 mangkuk sayur.',
              'Menjaga energi siang hari dan asupan serat.',
              'Entri makan siang di Food Diary',
            ),
            (
              'Cek Hidrasi Sore',
              'hydration',
              '15:30',
              5,
              'Minum 1–2 gelas air (250–500 ml) untuk mengejar target hidrasi harian.',
              'Mencegah dehidrasi ringan sebelum latihan sore.',
              'Volume air (ml) tercatat',
            ),
            (
              'Latihan Kekuatan / Gerak Terjadwal',
              'workout',
              '17:30',
              40,
              'Ikuti program Full Body A/B (3 set per gerakan) atau jalan cepat 30 menit.',
              'Merangsang pertumbuhan otot dan kebugaran jantung.',
              'Sesi latihan & RPE tercatat',
            ),
            (
              'Makan Malam Pemulihan',
              'meal',
              '19:30',
              25,
              'Lengkapi sisa kebutuhan protein harian dengan porsi seimbang dan sayur.',
              'Mendukung sintesis protein otot saat tidur.',
              'Entri makan malam di Food Diary',
            ),
            (
              'Persiapan Tidur (7–8 Jam)',
              'sleep',
              '22:00',
              15,
              'Kurangi cahaya gawai, catat jam tidur, dan targetkan durasi tidur 7–8 jam.',
              'Pemulihan sistem saraf dan jaringan otot.',
              'Durasi & kualitas tidur tercatat',
            ),
          ];

    for (final item in items) {
      await _db.into(_db.dailyRoutines).insert(
            DailyRoutinesCompanion.insert(
              dateKey: dateKey,
              title: item.$1,
              category: item.$2,
              scheduledTime: item.$3,
              durationMinutes: Value(item.$4),
              status: const Value('planned'),
              workdayMode: Value(workdayMode),
              description: Value(item.$5),
              purpose: Value(item.$6),
              recordedOutcome: Value(item.$7),
            ),
          );
    }
  }

  Future<int> addCustomRoutine({
    required String dateKey,
    required String title,
    required String category,
    required String scheduledTime,
    required int durationMinutes,
    required String description,
    String purpose = '',
    String workdayMode = 'normal',
  }) async {
    final id = await _db.into(_db.dailyRoutines).insert(
          DailyRoutinesCompanion.insert(
            dateKey: dateKey,
            title: title.trim(),
            category: category,
            scheduledTime: scheduledTime,
            durationMinutes: Value(durationMinutes),
            description: Value(description.trim()),
            purpose: Value(purpose.trim()),
            workdayMode: Value(workdayMode),
            isCustom: const Value(true),
          ),
        );
    await _syncById(id);
    return id;
  }

  Future<void> updateRoutineDetails({
    required int id,
    required String title,
    required String scheduledTime,
    required int durationMinutes,
    required String description,
  }) async {
    await (_db.update(_db.dailyRoutines)..where((t) => t.id.equals(id))).write(
      DailyRoutinesCompanion(
        title: Value(title.trim()),
        scheduledTime: Value(scheduledTime),
        durationMinutes: Value(durationMinutes),
        description: Value(description.trim()),
      ),
    );
    await _syncById(id);
  }

  Future<void> deleteRoutine(int id) async {
    if (_scheduler != null) {
      final row = await (_db.select(_db.dailyRoutines)
            ..where((t) => t.id.equals(id)))
          .getSingleOrNull();
      if (row != null) {
        await _scheduler.cancelForRoutine(row);
      }
    }
    await (_db.delete(_db.dailyRoutines)..where((t) => t.id.equals(id))).go();
  }

  Future<void> saveTemplateForMode(
      String workdayMode, List<DailyRoutine> routines) async {
    final payload = routines
        .map((r) => {
              'title': r.title,
              'category': r.category,
              'scheduledTime': r.scheduledTime,
              'durationMinutes': r.durationMinutes,
              'description': r.description,
              'purpose': r.purpose,
              'recordedOutcome': r.recordedOutcome,
            })
        .toList();

    await (_db.delete(_db.routineTemplates)
          ..where((t) => t.workdayMode.equals(workdayMode)))
        .go();
    await _db.into(_db.routineTemplates).insert(
          RoutineTemplatesCompanion.insert(
            workdayMode: workdayMode,
            itemsJson: jsonEncode(payload),
          ),
        );
  }

  Future<void> updateStatus(int id, String newStatus) async {
    await (_db.update(_db.dailyRoutines)..where((t) => t.id.equals(id)))
        .write(DailyRoutinesCompanion(status: Value(newStatus)));
    await _syncById(id);
  }

  /// Ganti rutinitas dengan alternatif sekategori, mencatat asal -> pengganti + alasan tanpa target ganda.
  Future<void> swapRoutine({
    required DailyRoutine original,
    required RoutineAlternative replacement,
    required String reason,
  }) async {
    await (_db.update(_db.dailyRoutines)
          ..where((t) => t.id.equals(original.id)))
        .write(
      DailyRoutinesCompanion(
        title: Value(replacement.title),
        category: Value(replacement.category),
        durationMinutes: Value(replacement.durationMinutes),
        description: Value(replacement.description),
        purpose: Value(replacement.purpose),
        swappedFromTitle: Value(original.title),
        swapReason: Value(reason),
        status: const Value('planned'),
      ),
    );

    await _db.into(_db.routineActionLogs).insert(
          RoutineActionLogsCompanion.insert(
            dateKey: original.dateKey,
            routineId: Value(original.id),
            targetKind: 'routine',
            actionType: 'swap',
            fromTitle: original.title,
            toTitle: Value(replacement.title),
            reason: Value(reason),
            followUp: const Value('swap'),
          ),
        );
  }

  /// Jadwal ulang tanpa menggandakan target atau membuat duplikat.
  Future<void> reschedule(int id, String newTime) async {
    await (_db.update(_db.dailyRoutines)..where((t) => t.id.equals(id))).write(
      DailyRoutinesCompanion(
        scheduledTime: Value(newTime),
        status: const Value('rescheduled'),
      ),
    );
    await _syncById(id);
  }

  /// Aturan deterministik untuk alasan lewati.
  Future<SkipRuleAdvice> evaluateAndRecordSkip({
    required String dateKey,
    int? routineId,
    required String targetKind, // 'routine' | 'workout' | 'meal' | 'hydration'
    required String itemTitle,
    required String reason,
    required String followUp, // 'reschedule' | 'swap' | 'skip_today'
    String? newTimeIfReschedule,
    String? painArea,
    String notes = '',
  }) async {
    await _db.into(_db.routineActionLogs).insert(
          RoutineActionLogsCompanion.insert(
            dateKey: dateKey,
            routineId: Value(routineId),
            targetKind: targetKind,
            actionType: 'skip',
            fromTitle: itemTitle,
            reason: Value(reason),
            painArea: Value(painArea),
            followUp: Value(followUp),
            notes: Value(notes),
          ),
        );

    if (routineId != null) {
      if (followUp == 'reschedule' && newTimeIfReschedule != null) {
        await (_db.update(_db.dailyRoutines)
              ..where((t) => t.id.equals(routineId)))
            .write(
          DailyRoutinesCompanion(
            scheduledTime: Value(newTimeIfReschedule),
            status: const Value('rescheduled'),
            skipReason: Value(reason),
            skipNotes: Value(notes),
          ),
        );
      } else {
        await (_db.update(_db.dailyRoutines)
              ..where((t) => t.id.equals(routineId)))
            .write(
          DailyRoutinesCompanion(
            status: const Value('skipped'),
            skipReason: Value(reason),
            skipNotes: Value(notes),
          ),
        );
      }
    }

    // Hitung frekuensi alasan sama dalam 7 hari terakhir
    final cutoff = DateTime.now().subtract(const Duration(days: 7));
    final recentSkips = await (_db.select(_db.routineActionLogs)
          ..where((t) =>
              t.actionType.equals('skip') &
              t.reason.equals(reason) &
              t.createdAt.isBiggerOrEqualValue(cutoff)))
        .get();
    final repeated = recentSkips.length >= 3;

    if (reason == 'Nyeri/cedera') {
      return SkipRuleAdvice(
        advice:
            'Gerakan terkait ${painArea ?? "area nyeri"} dikeluarkan dari rekomendasi. Pertimbangkan evaluasi tenaga kesehatan bila nyeri berlanjut.',
        shouldExcludePainArea: true,
        shouldShowProfessionalReferral: true,
        repeatedPatternDetected: repeated,
      );
    }
    if (reason == 'Lelah' ||
        reason == 'Kurang tidur' ||
        reason == 'Sakit/tidak enak badan') {
      return SkipRuleAdvice(
        advice:
            'Intensitas latihan diturunkan dan beralih ke pemulihan ringan. Tidak ada penggandaan beban di hari berikutnya.',
        shouldLowerIntensity: true,
        repeatedPatternDetected: repeated,
      );
    }
    if (reason == 'Sibuk/lembur') {
      return SkipRuleAdvice(
        advice:
            'Gunakan versi singkat 10–20 menit atau aktivitas kantor 3–10 menit agar tetap konsisten tanpa membebani jadwal.',
        shouldSuggestShortVersion: true,
        repeatedPatternDetected: repeated,
      );
    }
    if (reason == 'Tidak nafsu makan/sudah kenyang') {
      return SkipRuleAdvice(
        advice: repeated
            ? 'Alasan tidak nafsu makan muncul berulang (≥3x/minggu). Jangan memaksa asupan kalori; pertimbangkan konsultasi dengan tenaga kesehatan/ahli gizi.'
            : 'Tidak masalah melewatkan atau menunda porsi makan; aplikasi tidak memaksa kalori atau mengasumsikan nol konsumsi.',
        shouldShowProfessionalReferral: repeated,
        repeatedPatternDetected: repeated,
      );
    }

    return SkipRuleAdvice(
      advice: repeated
          ? 'Alasan "$reason" berulang ≥3x minggu ini. Anda dapat menggeser jam rutinitas di jadwal agar lebih realistis.'
          : 'Dicatat dengan aman tanpa hukuman dan tanpa menggandakan target esok hari.',
      repeatedPatternDetected: repeated,
    );
  }

  /// Statistik alasan lewati dalam 7 hari terakhir (netral, untuk laporan mingguan).
  Stream<Map<String, int>> watchWeeklySkipStats() {
    final now = DateTime.now();
    final weekAgo = IdFormatters.dateKey(now.subtract(const Duration(days: 7)));
    return (_db.select(_db.routineActionLogs)
          ..where((t) =>
              t.actionType.equals('skip') &
              t.dateKey.isBiggerOrEqualValue(weekAgo)))
        .watch()
        .map((rows) {
      final map = <String, int>{};
      for (final r in rows) {
        final key = r.reason ?? 'Lainnya';
        map[key] = (map[key] ?? 0) + 1;
      }
      return map;
    });
  }
}

class LocalNotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  Future<void> init() async {
    if (kIsWeb || _initialized) return;
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const settings = InitializationSettings(android: androidInit);
    await _plugin.initialize(settings);
    _initialized = true;
  }

  Future<bool> requestPermissionIfNeeded() async {
    if (kIsWeb) return false;
    await init();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return false;
    final granted = await android.requestNotificationsPermission();
    return granted ?? false;
  }

  Future<void> showImmediateReminder(String title, String body) async {
    if (kIsWeb) return;
    await init();
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'chad_routine_reminders',
        'Pengingat Kesehatan Harian',
        channelDescription: 'Pengingat hidrasi, makan, latihan, dan tidur.',
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
      ),
    );
    await _plugin.show(1001, title, body, details);
  }
}

final routineRepositoryProvider = Provider<RoutineRepository>((ref) {
  return RoutineRepository(
    ref.watch(appDatabaseProvider),
    ref.watch(routineNotificationSchedulerProvider),
  );
});

final notificationServiceProvider = Provider<LocalNotificationService>(
  (ref) => LocalNotificationService(),
);

final dailyRoutinesProvider =
    StreamProvider.family<List<DailyRoutine>, String>((ref, dateKey) {
  return ref.watch(routineRepositoryProvider).watchRoutinesForDate(dateKey);
});

final weeklySkipStatsProvider = StreamProvider<Map<String, int>>((ref) {
  return ref.watch(routineRepositoryProvider).watchWeeklySkipStats();
});
