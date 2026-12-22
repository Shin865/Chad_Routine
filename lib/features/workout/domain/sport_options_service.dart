import 'package:flutter/material.dart';
import '../../../core/database/app_database.dart';

class SportOption {
  final String slug;
  final String name;
  final String
      category; // strength | cardio | recreation | mobility | yoga_core | recovery | office_micro
  final String categoryLabel;
  final String description;
  final String benefits;
  final String level;
  final int suggestedDurationMinutes;
  final String equipment;
  final String location; // rumah | gym | luar_ruang | kantor
  final String safetyWarning;
  final IconData icon;
  final bool countsAsStrengthDay;
  final bool countsAsModerateCardio;

  const SportOption({
    required this.slug,
    required this.name,
    required this.category,
    required this.categoryLabel,
    required this.description,
    required this.benefits,
    required this.level,
    required this.suggestedDurationMinutes,
    required this.equipment,
    required this.location,
    required this.safetyWarning,
    required this.icon,
    this.countsAsStrengthDay = false,
    this.countsAsModerateCardio = true,
  });
}

class SportRecommendationItem {
  final SportOption option;
  final String reason;
  final int suggestedMinutes;

  const SportRecommendationItem({
    required this.option,
    required this.reason,
    required this.suggestedMinutes,
  });
}

class WeeklyWhoProgress {
  final int cardioMinutesThisWeek;
  final int cardioTargetMin; // WHO: 150 mnt/minggu
  final int cardioTargetMax; // WHO: 300 mnt/minggu
  final int strengthDaysThisWeek;
  final int strengthTargetDays; // WHO: >= 2 hari/minggu
  final String sourceNote;

  const WeeklyWhoProgress({
    required this.cardioMinutesThisWeek,
    this.cardioTargetMin = 150,
    this.cardioTargetMax = 300,
    required this.strengthDaysThisWeek,
    this.strengthTargetDays = 2,
    this.sourceNote =
        'Acuan WHO (2020): 150–300 menit aktivitas sedang/minggu + penguatan otot ≥ 2 hari/minggu.',
  });
}

class SportOptionsService {
  static const List<SportOption> catalog = [
    SportOption(
      slug: 'strength_home',
      name: 'Latihan Kekuatan Rumah (Full Body)',
      category: 'strength',
      categoryLabel: 'Latihan Kekuatan',
      description:
          'Latihan beban tubuh, dumbbell, atau resistance band untuk membangun otot.',
      benefits:
          'Meningkatkan massa dan kekuatan otot, menjaga kepadatan tulang.',
      level: 'Beginner',
      suggestedDurationMinutes: 35,
      equipment: 'Tanpa alat / Dumbbell / Band',
      location: 'rumah',
      safetyWarning: 'Jaga teknik, hentikan jika nyeri sendi atau pusing.',
      icon: Icons.fitness_center,
      countsAsStrengthDay: true,
      countsAsModerateCardio: false,
    ),
    SportOption(
      slug: 'strength_gym',
      name: 'Latihan Kekuatan Gym',
      category: 'strength',
      categoryLabel: 'Latihan Kekuatan',
      description:
          'Latihan beban terstruktur di gym menggunakan mesin, dumbbell, barbell, atau kabel.',
      benefits: 'Beban mudah diatur bertahap untuk hipertrofi pemula.',
      level: 'Beginner',
      suggestedDurationMinutes: 45,
      equipment: 'Mesin / Dumbbell / Barbell / Kabel',
      location: 'gym',
      safetyWarning: 'Mulai dengan beban ringan untuk menguasai gerakan.',
      icon: Icons.sports_gymnastics,
      countsAsStrengthDay: true,
      countsAsModerateCardio: false,
    ),
    SportOption(
      slug: 'brisk_walk',
      name: 'Jalan Cepat (Brisk Walk)',
      category: 'cardio',
      categoryLabel: 'Kardio',
      description:
          'Jalan kaki dengan tempo cepat namun masih dapat berbicara singkat.',
      benefits:
          'Ramah sendi, mendukung kesehatan jantung dan pembakaran energi bertahap.',
      level: 'Semua Level',
      suggestedDurationMinutes: 30,
      equipment: 'Sepatu nyaman',
      location: 'luar_ruang',
      safetyWarning:
          'Perhatikan lalu lintas dan permukaan jalan; minum air cukup.',
      icon: Icons.directions_walk,
    ),
    SportOption(
      slug: 'light_jog',
      name: 'Lari Ringan / Jogging',
      category: 'cardio',
      categoryLabel: 'Kardio',
      description: 'Lari santai intensitas sedang dengan napas terkontrol.',
      benefits: 'Meningkatkan kebugaran kardiorespirasi dan daya tahan.',
      level: 'Beginner–Menengah',
      suggestedDurationMinutes: 25,
      equipment: 'Sepatu lari',
      location: 'luar_ruang',
      safetyWarning:
          'Hindari jika lutut/pergelangan kaki sedang nyeri; ganti ke jalan cepat atau sepeda.',
      icon: Icons.directions_run,
    ),
    SportOption(
      slug: 'cycling',
      name: 'Bersepeda Santai / Statis',
      category: 'cardio',
      categoryLabel: 'Kardio',
      description:
          'Bersepeda di luar ruang atau sepeda statis dengan hambatan ringan–sedang.',
      benefits: 'Kardio rendah benturan (low-impact), aman untuk sendi lutut.',
      level: 'Semua Level',
      suggestedDurationMinutes: 30,
      equipment: 'Sepeda / Sepeda statis',
      location: 'luar_ruang',
      safetyWarning: 'Gunakan helm di jalan raya dan atur tinggi sadel.',
      icon: Icons.directions_bike,
    ),
    SportOption(
      slug: 'jump_rope',
      name: 'Lompat Tali (Interval Ringan)',
      category: 'cardio',
      categoryLabel: 'Kardio',
      description:
          'Lompat tali singkat diselingi istirahat (mis. 30 dtk aktif, 30 dtk istirahat).',
      benefits: 'Melatih koordinasi, betis, dan kebugaran dalam waktu singkat.',
      level: 'Beginner',
      suggestedDurationMinutes: 15,
      equipment: 'Tali lompat',
      location: 'rumah',
      safetyWarning:
          'Gunakan alas yang empuk; hindari jika ada nyeri lutut atau pergelangan kaki.',
      icon: Icons.sports,
    ),
    SportOption(
      slug: 'stairs',
      name: 'Naik Turun Tangga',
      category: 'cardio',
      categoryLabel: 'Kardio',
      description:
          'Naik tangga dengan tempo terkontrol sebagai latihan kardio & kaki praktis.',
      benefits:
          'Menguatkan otot kaki dan meningkatkan detak jantung tanpa alat khusus.',
      level: 'Semua Level',
      suggestedDurationMinutes: 15,
      equipment: 'Tangga aman berpegangan',
      location: 'kantor',
      safetyWarning:
          'Gunakan pegangan tangga bila perlu; hindari jika lutut nyeri.',
      icon: Icons.stairs,
    ),
    SportOption(
      slug: 'swimming',
      name: 'Renang',
      category: 'recreation',
      categoryLabel: 'Olahraga Rekreasi',
      description:
          'Berenang santai atau lap sedang untuk melatih seluruh tubuh tanpa beban sendi.',
      benefits: 'Kardio menyeluruh dan ramah sendi.',
      level: 'Semua Level',
      suggestedDurationMinutes: 35,
      equipment: 'Pakaian & kacamata renang',
      location: 'luar_ruang',
      safetyWarning: 'Lakukan pemanasan dan jangan berenang saat pusing/kram.',
      icon: Icons.pool,
    ),
    SportOption(
      slug: 'badminton',
      name: 'Badminton',
      category: 'recreation',
      categoryLabel: 'Olahraga Rekreasi',
      description:
          'Permainan raket yang melatih kelincahan, refleks, dan daya tahan.',
      benefits: 'Kardio menyenangkan dan sosial.',
      level: 'Semua Level',
      suggestedDurationMinutes: 45,
      equipment: 'Raket & shuttlecock',
      location: 'luar_ruang',
      safetyWarning:
          'Lakukan pemanasan bahu, lutut, dan pergelangan kaki sebelum bermain.',
      icon: Icons.sports_tennis,
    ),
    SportOption(
      slug: 'futsal',
      name: 'Futsal',
      category: 'recreation',
      categoryLabel: 'Olahraga Rekreasi',
      description:
          'Olahraga tim intensitas bervariasi dengan sprint singkat dan kelincahan.',
      benefits: 'Kardio tinggi dan melatih kekuatan kaki.',
      level: 'Menengah',
      suggestedDurationMinutes: 45,
      equipment: 'Sepatu futsal',
      location: 'luar_ruang',
      safetyWarning:
          'Waspada cedera engkel/lutut; hentikan jika ada benturan atau nyeri.',
      icon: Icons.sports_soccer,
    ),
    SportOption(
      slug: 'mobility_stretch',
      name: 'Mobilitas & Peregangan',
      category: 'mobility',
      categoryLabel: 'Mobilitas / Peregangan',
      description:
          'Rangkaian gerak sendi bahu, pinggul, dan punggung untuk mengurangi kaku.',
      benefits: 'Memperbaiki postur dan mempercepat pemulihan antar latihan.',
      level: 'Semua Level',
      suggestedDurationMinutes: 15,
      equipment: 'Matras (opsional)',
      location: 'rumah',
      safetyWarning:
          'Regangkan hingga terasa tarikan nyaman, bukan nyeri tajam.',
      icon: Icons.accessibility_new,
      countsAsModerateCardio: false,
    ),
    SportOption(
      slug: 'yoga_core',
      name: 'Yoga & Penguatan Core',
      category: 'yoga_core',
      categoryLabel: 'Yoga / Core',
      description:
          'Kombinasi pernapasan, stabilitas inti tubuh, dan keseimbangan.',
      benefits:
          'Meningkatkan kontrol inti tubuh, fleksibilitas, dan relaksasi.',
      level: 'Beginner',
      suggestedDurationMinutes: 25,
      equipment: 'Matras',
      location: 'rumah',
      safetyWarning:
          'Modifikasi pose bila punggung bawah atau pergelangan terasa tegang.',
      icon: Icons.self_improvement,
      countsAsModerateCardio: false,
    ),
    SportOption(
      slug: 'active_recovery',
      name: 'Pemulihan Aktif (Jalan Santai & Napas)',
      category: 'recovery',
      categoryLabel: 'Recovery',
      description:
          'Aktivitas sangat ringan di hari jeda antar sesi latihan kekuatan.',
      benefits: 'Melancarkan aliran darah dan menurunkan pegal otot.',
      level: 'Semua Level',
      suggestedDurationMinutes: 20,
      equipment: 'Tanpa alat',
      location: 'rumah',
      safetyWarning: 'Jaga intensitas tetap ringan dan santai.',
      icon: Icons.spa,
      countsAsModerateCardio: true,
    ),
    SportOption(
      slug: 'office_micro',
      name: 'Aktivitas Kantor 3–10 Menit',
      category: 'office_micro',
      categoryLabel: 'Aktivitas Kantor',
      description:
          'Peregangan leher, bahu, punggung, serta jalan singkat di sela jam kerja.',
      benefits: 'Mengurangi kekakuan duduk lama tanpa mengganggu jadwal kerja.',
      level: 'Semua Level',
      suggestedDurationMinutes: 8,
      equipment: 'Tanpa alat',
      location: 'kantor',
      safetyWarning:
          'Gerak perlahan; cocok saat lembur atau waktu sangat terbatas.',
      icon: Icons.work_outline,
      countsAsModerateCardio: true,
    ),
  ];

  static WeeklyWhoProgress calculateWeeklyProgress(
      List<WorkoutSession> weekSessions) {
    int cardioMins = 0;
    final Set<String> strengthDateKeys = {};

    for (final s in weekSessions) {
      if (s.status != 'completed') continue;
      if (s.activityCategory == 'strength' ||
          s.programType.startsWith('full_body') ||
          s.programType == 'short_20m') {
        strengthDateKeys.add(s.dateKey);
      } else {
        final opt = catalog.where((c) => c.slug == s.sportSlug).firstOrNull;
        if (opt == null || opt.countsAsModerateCardio) {
          cardioMins += s.durationMinutes;
        }
      }
    }

    return WeeklyWhoProgress(
      cardioMinutesThisWeek: cardioMins,
      strengthDaysThisWeek: strengthDateKeys.length,
    );
  }

  static List<SportRecommendationItem> recommend({
    required String? bodyConditionChoice,
    required String workdayMode,
    required int availableMinutes,
    required WeeklyWhoProgress weeklyProgress,
    String? painArea,
    String preferredWorkoutMode = 'home',
  }) {
    final painLower = painArea?.trim().toLowerCase() ?? '';
    final filtered = catalog.where((opt) {
      if (painLower.isNotEmpty) {
        if ((painLower.contains('lutut') || painLower.contains('kaki')) &&
            (opt.slug == 'light_jog' ||
                opt.slug == 'jump_rope' ||
                opt.slug == 'futsal')) {
          return false;
        }
        if (painLower.contains('bahu') && opt.slug == 'badminton') {
          return false;
        }
      }
      return true;
    }).toList();

    final recs = <SportRecommendationItem>[];

    // 1. Jika hari lembur/waktu terbatas -> aktivitas kantor/mikro atau sesi singkat
    if (workdayMode == 'overtime' ||
        workdayMode == 'limited_time' ||
        availableMinutes <= 15) {
      final micro = filtered.firstWhere((o) => o.slug == 'office_micro',
          orElse: () => filtered.first);
      recs.add(SportRecommendationItem(
        option: micro,
        suggestedMinutes: availableMinutes < 10 ? availableMinutes : 10,
        reason:
            'Mode kerja padat/waktu terbatas: aktivitas 3–10 menit tetap menjaga konsistensi tanpa membebani pemulihan.',
      ));
    }

    // 2. Sesuai pilihan kondisi tubuh & target WHO
    if (bodyConditionChoice == 'gainMuscle') {
      final strengthSlug =
          preferredWorkoutMode == 'gym' ? 'strength_gym' : 'strength_home';
      final strength = filtered.firstWhere((o) => o.slug == strengthSlug,
          orElse: () => filtered.first);
      recs.add(SportRecommendationItem(
        option: strength,
        suggestedMinutes: availableMinutes.clamp(20, 45),
        reason:
            'Fokus menambah massa otot: prioritaskan latihan kekuatan (progres mingguan: ${weeklyProgress.strengthDaysThisWeek}/${weeklyProgress.strengthTargetDays} hari WHO).',
      ));
      final walk = filtered.where((o) => o.slug == 'brisk_walk').firstOrNull;
      if (walk != null) {
        recs.add(SportRecommendationItem(
          option: walk,
          suggestedMinutes: 20,
          reason:
              'Kardio ringan ramah pemulihan untuk mendukung kebugaran tanpa mengganggu surplus energi.',
        ));
      }
    } else if (bodyConditionChoice == 'reduceFat') {
      final strengthSlug =
          preferredWorkoutMode == 'gym' ? 'strength_gym' : 'strength_home';
      final strength =
          filtered.where((o) => o.slug == strengthSlug).firstOrNull;
      if (strength != null) {
        recs.add(SportRecommendationItem(
          option: strength,
          suggestedMinutes: availableMinutes.clamp(20, 40),
          reason: 'Menjaga massa otot selama penurunan lemak konservatif.',
        ));
      }
      final cardio =
          filtered.where((o) => o.slug == 'brisk_walk').firstOrNull ??
              filtered.where((o) => o.slug == 'cycling').firstOrNull;
      if (cardio != null) {
        recs.add(SportRecommendationItem(
          option: cardio,
          suggestedMinutes: availableMinutes.clamp(20, 35),
          reason:
              'Kardio bertahap ramah sendi menuju target WHO (${weeklyProgress.cardioMinutesThisWeek}/${weeklyProgress.cardioTargetMin} mnt/minggu).',
        ));
      }
    } else {
      // Merasa sudah sesuai / kombinasi seimbang
      final strengthSlug =
          preferredWorkoutMode == 'gym' ? 'strength_gym' : 'strength_home';
      final strength =
          filtered.where((o) => o.slug == strengthSlug).firstOrNull;
      if (strength != null && weeklyProgress.strengthDaysThisWeek < 2) {
        recs.add(SportRecommendationItem(
          option: strength,
          suggestedMinutes: availableMinutes.clamp(20, 40),
          reason:
              'Kombinasi seimbang: memenuhi anjuran penguatan otot WHO (≥2 hari/minggu).',
        ));
      }
      final rec = filtered.where((o) => o.slug == 'cycling').firstOrNull ??
          filtered.where((o) => o.slug == 'brisk_walk').firstOrNull;
      if (rec != null) {
        recs.add(SportRecommendationItem(
          option: rec,
          suggestedMinutes: availableMinutes.clamp(20, 30),
          reason:
              'Menjaga kebugaran jantung menuju acuan WHO 150 menit/minggu.',
        ));
      }
    }

    // 3. Opsi mobilitas/recovery selalu tersedia sebagai pelengkap aman
    final mob = filtered.where((o) => o.slug == 'mobility_stretch').firstOrNull;
    if (mob != null && recs.length < 3) {
      recs.add(SportRecommendationItem(
        option: mob,
        suggestedMinutes: 15,
        reason:
            'Mobilitas & peregangan aman untuk semua kondisi termasuk hari sibuk atau pemulihan.',
      ));
    }

    return recs;
  }
}
