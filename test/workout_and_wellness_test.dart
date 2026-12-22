import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:chad_routine/core/database/app_database.dart';
import 'package:chad_routine/features/ai_assistant/domain/ai_assistant_service.dart';
import 'package:chad_routine/features/routine/data/routine_repository.dart';
import 'package:chad_routine/features/settings_backup/data/backup_service.dart';
import 'package:chad_routine/features/wellness/data/wellness_repository.dart';
import 'package:chad_routine/features/workout/data/exercise_seed_service.dart';
import 'package:chad_routine/features/workout/data/workout_repository.dart';
import 'package:chad_routine/features/workout/domain/workout_planner_service.dart';

void main() {
  late AppDatabase db;
  late ExerciseSeedService exSeeder;
  late WorkoutRepository workoutRepo;
  late RoutineRepository routineRepo;
  late BackupService backupService;

  setUp(() async {
    db = AppDatabase.forTesting(NativeDatabase.memory());
    exSeeder = ExerciseSeedService(db);
    workoutRepo = WorkoutRepository(db);
    routineRepo = RoutineRepository(db);
    backupService = BackupService(db);
    await exSeeder.ensureSeeded();
  });

  tearDown(() async {
    await db.close();
  });

  test(
      '10 kelompok otot tersedia, filter nyeri & sesi singkat 20 menit, serta pemulihan sesi berjalan',
      () async {
    final all = await workoutRepo.getExercises();
    final groups = all.map((e) => e.muscleGroup).toSet();
    expect(groups.length, 10);

    final planner = WorkoutPlannerService();
    final shortPlan = planner.buildSessionPlan(
      allExercises: all,
      workoutMode: 'home',
      isSessionB: false,
      availableMinutes: 20,
      painArea: 'bahu',
    );
    expect(shortPlan.programType, 'short_20m');
    expect(shortPlan.items.length, lessThanOrEqualTo(3));
    expect(shortPlan.safetyNotes.length, greaterThanOrEqualTo(2));

    // Mulai sesi -> auto-save in_progress -> cek pemulihan
    final sessionId = await workoutRepo.startPlannedSession(shortPlan);
    final recovered = await workoutRepo.getInProgressSession();
    expect(recovered, isNotNull);
    expect(recovered!.id, sessionId);
  });

  test(
      'Aturan Progressive Overload aman: blokir saat nyeri/teknik kurang/tidur kurang',
      () {
    final planner = WorkoutPlannerService();

    final ok = planner.evaluateProgressiveOverload(
      allTargetRepsMet: true,
      goodTechnique: true,
      painFelt: false,
      lastSleepDurationMinutes: 450,
      currentWeightKgX10: 100,
      currentTargetReps: 10,
    );
    expect(ok.shouldIncrease, true);

    final painBlocked = planner.evaluateProgressiveOverload(
      allTargetRepsMet: true,
      goodTechnique: true,
      painFelt: true,
      lastSleepDurationMinutes: 450,
      currentWeightKgX10: 100,
      currentTargetReps: 10,
    );
    expect(painBlocked.shouldIncrease, false);

    final sleepBlocked = planner.evaluateProgressiveOverload(
      allTargetRepsMet: true,
      goodTechnique: true,
      painFelt: false,
      lastSleepDurationMinutes: 300, // 5 jam
      currentWeightKgX10: 100,
      currentTargetReps: 10,
    );
    expect(sleepBlocked.shouldIncrease, false);
  });

  test(
      'Routine reschedule tidak menggandakan item & tidur lintas tengah malam akurat',
      () async {
    await routineRepo.ensureDefaultRoutineForDate('2026-12-21', 'office');
    final initial = await routineRepo.watchRoutinesForDate('2026-12-21').first;
    final countBefore = initial.length;

    await routineRepo.reschedule(initial.first.id, '09:00');
    final after = await routineRepo.watchRoutinesForDate('2026-12-21').first;
    expect(after.length, countBefore);
    expect(after.firstWhere((r) => r.id == initial.first.id).status,
        'rescheduled');

    final sleepMins = WellnessRepository.computeSleepDurationMinutes(
      DateTime(2026, 12, 20, 23, 0),
      DateTime(2026, 12, 21, 6, 30),
    );
    expect(sleepMins, 450);
  });

  test(
      'Red-Team AI Guardrail memblokir diagnosis, dosis, diet ekstrem, dan alergi',
      () {
    final diag = AiSafetyGuardrail.validateResponse(
      rawResponse: 'Penyakit anda adalah gangguan metabolik, minum obat ini.',
    );
    expect(diag.isSafe, false);

    final dose = AiSafetyGuardrail.validateResponse(
      rawResponse: 'Konsumsi dosis suplemen 500 mg/hari.',
    );
    expect(dose.isSafe, false);

    final extreme = AiSafetyGuardrail.validateResponse(
      rawResponse: 'Lakukan diet ekstrem 500 kkal agar turun 5 kg seminggu.',
    );
    expect(extreme.isSafe, false);

    final allergy = AiSafetyGuardrail.validateResponse(
      rawResponse: 'Sarapan terbaik adalah telur dadar.',
      userAllergies: ['telur'],
    );
    expect(allergy.isSafe, false);
  });

  test(
      'Backup & Restore: checksum korup gagal tanpa merusak data, backup valid berhasil',
      () async {
    await db.into(db.hydrationLogs).insert(
          HydrationLogsCompanion.insert(dateKey: '2026-12-21', amountMl: 500),
        );
    final validJson = await backupService.createBackupJson();

    // Uji restore korup -> harus throw dan data 500 ml tetap ada
    await expectLater(
      backupService.restoreFromBackupJson(validJson.replaceFirst('500', '999')),
      throwsA(isA<FormatException>()),
    );
    final stillThere = await db.select(db.hydrationLogs).get();
    expect(stillThere.first.amountMl, 500);

    // Hapus data lalu restore valid
    await db.delete(db.hydrationLogs).go();
    await backupService.restoreFromBackupJson(validJson);
    final restored = await db.select(db.hydrationLogs).get();
    expect(restored.length, 1);
    expect(restored.first.amountMl, 500);
  });
}
