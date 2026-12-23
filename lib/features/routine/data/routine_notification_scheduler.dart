import 'package:drift/drift.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;
import '../../../core/database/app_database.dart';
import '../../../core/database/database_provider.dart';

class RoutineNotificationConfig {
  final bool enabled;
  final int leadMinutes; // 5 | 10 | 15

  const RoutineNotificationConfig({
    this.enabled = true,
    this.leadMinutes = 5,
  });
}

class ScheduledReminderPlan {
  final int notificationId;
  final int? routineId;
  final String dateKey;
  final String title;
  final String body;
  final DateTime fireTimeLocal;

  const ScheduledReminderPlan({
    required this.notificationId,
    this.routineId,
    required this.dateKey,
    required this.title,
    required this.body,
    required this.fireTimeLocal,
  });
}

/// Scheduler notifikasi deterministik untuk pengingat rutinitas
/// default 5 menit sebelum jam terjadwal di zona waktu lokal pengguna.
class RoutineNotificationScheduler {
  static const String _prefEnabledKey = 'routine_reminders_enabled';
  static const String _prefLeadKey = 'routine_reminder_lead_minutes';
  static const String channelId = 'chadroutine_schedule';
  static const String channelName = 'Pengingat Rutinitas';

  final AppDatabase _db;
  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  RoutineNotificationScheduler(this._db,
      [FlutterLocalNotificationsPlugin? plugin])
      : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  /// ID notifikasi deterministik dari kombinasi tanggal + ID rutinitas.
  static int deterministicId(String dateKey, int routineId) {
    final compactDate = int.tryParse(dateKey.replaceAll('-', '')) ?? 20260101;
    final datePart = compactDate % 100000;
    final itemPart = routineId.abs() % 1000;
    return datePart * 1000 + itemPart;
  }

  /// Menghitung waktu notifikasi lokal = (jam item - leadMinutes).
  /// Mengembalikan null bila sudah lewat dibanding [nowLocal].
  static DateTime? computeFireTimeLocal({
    required String dateKey,
    required String scheduledTime, // 'HH:mm'
    required int leadMinutes,
    required DateTime nowLocal,
  }) {
    final dParts = dateKey.split('-');
    final tParts = scheduledTime.split(':');
    if (dParts.length != 3 || tParts.length != 2) return null;

    final year = int.tryParse(dParts[0]);
    final month = int.tryParse(dParts[1]);
    final day = int.tryParse(dParts[2]);
    final hour = int.tryParse(tParts[0]);
    final minute = int.tryParse(tParts[1]);
    if (year == null ||
        month == null ||
        day == null ||
        hour == null ||
        minute == null) {
      return null;
    }

    final itemTime = DateTime(year, month, day, hour, minute);
    final fireTime = itemTime.subtract(Duration(minutes: leadMinutes));
    if (!fireTime.isAfter(nowLocal)) {
      return null;
    }
    return fireTime;
  }

  /// Menyusun teks notifikasi spesifik tanpa emoji.
  static (String title, String body) buildNotificationCopy({
    required DailyRoutine routine,
    required int leadMinutes,
    String? mealMenuSummary,
  }) {
    final timeDot = routine.scheduledTime.replaceAll(':', '.');
    final title = '${routine.title} $timeDot, $leadMinutes menit lagi';
    final body = (mealMenuSummary != null && mealMenuSummary.trim().isNotEmpty)
        ? '$title. $mealMenuSummary'
        : (routine.description.isNotEmpty
            ? routine.description
            : 'Siapkan diri untuk melanjutkan jadwal harian Anda.');
    return (title, body);
  }

  /// Membangun daftar rencana notifikasi deterministik untuk jendela bergulir 7 hari.
  static List<ScheduledReminderPlan> buildRollingPlans({
    required List<DailyRoutine> routines,
    required int leadMinutes,
    required DateTime nowLocal,
    Map<String, String> mealSummaryByRoutineKey = const {},
    int windowDays = 7,
  }) {
    final cutoff = nowLocal.add(Duration(days: windowDays));
    final seenIds = <int>{};
    final plans = <ScheduledReminderPlan>[];

    for (final r in routines) {
      if (r.status != 'planned' && r.status != 'rescheduled') continue;
      final fireTime = computeFireTimeLocal(
        dateKey: r.dateKey,
        scheduledTime: r.scheduledTime,
        leadMinutes: leadMinutes,
        nowLocal: nowLocal,
      );
      if (fireTime == null || fireTime.isAfter(cutoff)) continue;

      final id = deterministicId(r.dateKey, r.id);
      if (!seenIds.add(id)) continue;

      final key = '${r.dateKey}_${r.id}';
      final (title, body) = buildNotificationCopy(
        routine: r,
        leadMinutes: leadMinutes,
        mealMenuSummary: mealSummaryByRoutineKey[key],
      );

      plans.add(ScheduledReminderPlan(
        notificationId: id,
        routineId: r.id,
        dateKey: r.dateKey,
        title: title,
        body: body,
        fireTimeLocal: fireTime,
      ));
    }

    plans.sort((a, b) => a.fireTimeLocal.compareTo(b.fireTimeLocal));
    return plans;
  }

  Future<void> init() async {
    if (_initialized) return;
    tz_data.initializeTimeZones();
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    await _plugin
        .initialize(const InitializationSettings(android: androidInit));
    _initialized = true;
  }

  Future<RoutineNotificationConfig> loadConfig() async {
    final prefs = await SharedPreferences.getInstance();
    return RoutineNotificationConfig(
      enabled: prefs.getBool(_prefEnabledKey) ?? true,
      leadMinutes: prefs.getInt(_prefLeadKey) ?? 5,
    );
  }

  Future<void> saveConfig(RoutineNotificationConfig config) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_prefEnabledKey, config.enabled);
    await prefs.setInt(_prefLeadKey, config.leadMinutes);
  }

  Future<bool> requestPermissionIfNeeded() async {
    await init();
    final android = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (android == null) return false;
    final granted = await android.requestNotificationsPermission();
    return granted ?? false;
  }

  Future<bool> canScheduleExactAlarms() async {
    try {
      await init();
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (android == null) return false;
      return await android.canScheduleExactNotifications() ?? false;
    } catch (_) {
      return false;
    }
  }

  Future<void> showImmediateReminder(String title, String body) async {
    await init();
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        channelId,
        channelName,
        channelDescription: 'Pengingat jadwal rutinitas, makan, dan latihan.',
        importance: Importance.defaultImportance,
        priority: Priority.defaultPriority,
      ),
    );
    await _plugin.show(999001, title, body, details);
  }

  Future<void> cancelForRoutine(DailyRoutine routine) async {
    final id = deterministicId(routine.dateKey, routine.id);
    try {
      await init();
      await _plugin.cancel(id);
    } catch (_) {
      // Pada lingkungan tes/web tanpa plugin native, tetap perbarui DB lokal.
    }
    await (_db.update(_db.inAppNotifications)
          ..where((t) => t.notificationId.equals(id)))
        .write(const InAppNotificationsCompanion(isCanceled: Value(true)));
  }

  Future<void> syncSingleRoutine(
    DailyRoutine routine, {
    String? mealMenuSummary,
  }) async {
    final config = await loadConfig();
    if (!config.enabled ||
        (routine.status != 'planned' && routine.status != 'rescheduled')) {
      await cancelForRoutine(routine);
      return;
    }

    final plans = buildRollingPlans(
      routines: [routine],
      leadMinutes: config.leadMinutes,
      nowLocal: DateTime.now(),
      mealSummaryByRoutineKey: mealMenuSummary != null
          ? {'${routine.dateKey}_${routine.id}': mealMenuSummary}
          : const {},
    );

    if (plans.isEmpty) {
      await cancelForRoutine(routine);
      return;
    }

    await _schedulePlan(plans.first);
  }

  Future<int> syncRollingWindow(List<DailyRoutine> routines,
      {Map<String, String> mealSummaryByRoutineKey = const {}}) async {
    final config = await loadConfig();
    if (!config.enabled) {
      for (final r in routines) {
        await cancelForRoutine(r);
      }
      return 0;
    }

    final plans = buildRollingPlans(
      routines: routines,
      leadMinutes: config.leadMinutes,
      nowLocal: DateTime.now(),
      mealSummaryByRoutineKey: mealSummaryByRoutineKey,
      windowDays: 7,
    );

    for (final p in plans) {
      await _schedulePlan(p);
    }
    return plans.length;
  }

  Future<void> _schedulePlan(ScheduledReminderPlan plan) async {
    // Simpan ke daftar notifikasi dalam aplikasi sebagai cadangan.
    await _db.into(_db.inAppNotifications).insertOnConflictUpdate(
          InAppNotificationsCompanion.insert(
            notificationId: plan.notificationId,
            routineId: Value(plan.routineId),
            dateKey: plan.dateKey,
            title: plan.title,
            body: plan.body,
            scheduledAt: plan.fireTimeLocal,
            isCanceled: const Value(false),
          ),
        );

    try {
      await init();
      final exact = await canScheduleExactAlarms();
      final mode = exact
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle;
      final tzTime = tz.TZDateTime.from(plan.fireTimeLocal.toUtc(), tz.UTC);

      await _plugin.zonedSchedule(
        plan.notificationId,
        plan.title,
        plan.body,
        tzTime,
        const NotificationDetails(
          android: AndroidNotificationDetails(
            channelId,
            channelName,
            channelDescription: 'Pengingat rutinitas 5 menit sebelumnya.',
            importance: Importance.high,
            priority: Priority.high,
          ),
        ),
        androidScheduleMode: mode,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
      );
    } catch (_) {
      // Tetap aman bila izin ditolak / berjalan di desktop / unit test.
    }
  }

  Stream<List<InAppNotification>> watchActiveInAppNotifications() {
    return (_db.select(_db.inAppNotifications)
          ..where((t) => t.isCanceled.equals(false))
          ..orderBy([(t) => OrderingTerm.asc(t.scheduledAt)]))
        .watch();
  }
}

final routineNotificationSchedulerProvider =
    Provider<RoutineNotificationScheduler>((ref) {
  return RoutineNotificationScheduler(ref.watch(appDatabaseProvider));
});

final inAppNotificationsProvider =
    StreamProvider<List<InAppNotification>>((ref) {
  return ref
      .watch(routineNotificationSchedulerProvider)
      .watchActiveInAppNotifications();
});
