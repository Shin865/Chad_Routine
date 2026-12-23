import 'package:flutter/material.dart';

/// Satu set ikon garis konsisten (Material Outlined) untuk seluruh aplikasi ChadRoutine.
/// Ukuran standar 20-24 dp, abu saat diam dan ink saat aktif. Tanpa mencampur set lain.
class AppIcons {
  AppIcons._();

  // Navigasi bawah (5 tujuan)
  static const IconData navHome = Icons.home_outlined;
  static const IconData navNutrition = Icons.restaurant_outlined;
  static const IconData navWorkout = Icons.fitness_center_outlined;
  static const IconData navProgress = Icons.show_chart_outlined;
  static const IconData navProfile = Icons.person_outline;

  // Header & affordance
  static const IconData bell = Icons.notifications_outlined;
  static const IconData info = Icons.info_outline;
  static const IconData chevronRight = Icons.chevron_right_outlined;
  static const IconData more = Icons.more_vert_outlined;
  static const IconData close = Icons.close_outlined;
  static const IconData add = Icons.add_outlined;
  static const IconData remove = Icons.remove_outlined;
  static const IconData check = Icons.check_outlined;
  static const IconData search = Icons.search_outlined;
  static const IconData filter = Icons.tune_outlined;
  static const IconData edit = Icons.edit_outlined;
  static const IconData delete = Icons.delete_outline;
  static const IconData swap = Icons.swap_horiz_outlined;
  static const IconData skip = Icons.skip_next_outlined;
  static const IconData refresh = Icons.refresh_outlined;
  static const IconData back = Icons.arrow_back_outlined;
  static const IconData settings = Icons.settings_outlined;
  static const IconData lock = Icons.lock_outline;
  static const IconData download = Icons.download_outlined;
  static const IconData upload = Icons.upload_outlined;
  static const IconData camera = Icons.photo_camera_outlined;
  static const IconData gallery = Icons.photo_library_outlined;
  static const IconData timer = Icons.timer_outlined;
  static const IconData schedule = Icons.schedule_outlined;
  static const IconData calendar = Icons.calendar_today_outlined;
  static const IconData star = Icons.star_outline;
  static const IconData starFilled = Icons.star;
  static const IconData warning = Icons.warning_amber_outlined;
  static const IconData error = Icons.error_outline;

  // Kategori & pintasan Home (2x3)
  static const IconData routine = Icons.event_note_outlined;
  static const IconData hydration = Icons.water_drop_outlined;
  static const IconData sleep = Icons.bedtime_outlined;
  static const IconData progress = Icons.trending_up_outlined;
  static const IconData workout = Icons.fitness_center_outlined;
  static const IconData mealPlan = Icons.calendar_month_outlined;
  static const IconData work = Icons.work_outline;
  static const IconData walk = Icons.directions_walk_outlined;
  static const IconData run = Icons.directions_run_outlined;
  static const IconData bike = Icons.directions_bike_outlined;
  static const IconData swim = Icons.pool_outlined;
  static const IconData mobility = Icons.self_improvement_outlined;
  static const IconData recovery = Icons.spa_outlined;
  static const IconData body = Icons.accessibility_new_outlined;
  static const IconData ai = Icons.auto_awesome_outlined;
  static const IconData scale = Icons.monitor_weight_outlined;
  static const IconData ruler = Icons.straighten_outlined;
  static const IconData muscle = Icons.bolt_outlined;
  static const IconData heart = Icons.favorite_outline;

  /// Peta kategori rutinitas ke ikon garis konsisten.
  static IconData forRoutineCategory(String category) {
    return switch (category) {
      'bangun' => Icons.wb_sunny_outlined,
      'hidrasi' => hydration,
      'makan' => navNutrition,
      'kerja' => work,
      'gerak' => walk,
      'latihan' => workout,
      'recovery' => recovery,
      'tidur' => sleep,
      _ => routine,
    };
  }

  /// Peta kategori olahraga ke ikon garis konsisten.
  static IconData forSportCategory(String category) {
    return switch (category) {
      'strength' => workout,
      'cardio' => run,
      'recreation' => Icons.sports_tennis_outlined,
      'mobility' => mobility,
      'yoga_core' => Icons.accessibility_new_outlined,
      'recovery' => recovery,
      'office_micro' => work,
      _ => walk,
    };
  }
}
