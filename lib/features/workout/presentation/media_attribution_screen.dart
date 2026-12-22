import 'package:flutter/material.dart';
import '../../../core/theme/app_tokens.dart';

class MediaAttributionScreen extends StatelessWidget {
  const MediaAttributionScreen({super.key});

  static const _assets = [
    ('pushup_start.png / pushup_end.png', 'Push-Up'),
    ('squat_start.png / squat_end.png', 'Bodyweight Squat'),
    ('plank_start.png / plank_end.png', 'Forearm Plank'),
    ('row_start.png / row_end.png', 'Dumbbell / Band Row'),
    ('ohp_start.png / ohp_end.png', 'Overhead Press'),
    ('rdl_start.png / rdl_end.png', 'Romanian Deadlift'),
    ('lunge_start.png / lunge_end.png', 'Split Squat / Lunge'),
    ('curl_start.png / curl_end.png', 'Biceps Curl'),
    ('tricep_start.png / tricep_end.png', 'Triceps Dip'),
    ('calf_start.png / calf_end.png', 'Standing Calf Raise'),
    ('glute_start.png / glute_end.png', 'Glute Bridge'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Atribusi Media Latihan')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spaceMd),
        children: [
          const Card(
            child: Padding(
              padding: EdgeInsets.all(AppTokens.spaceMd),
              child: Text(
                'Seluruh ilustrasi gerakan pada aplikasi ini dibundel secara offline di assets/exercises/ (tanpa video dan tanpa unduhan runtime). '
                'Semua aset dibuat khusus untuk proyek Personal Health & Muscle Coach di bawah lisensi CC0 1.0 Universal (Public Domain).',
              ),
            ),
          ),
          const SizedBox(height: 12),
          ..._assets.map((a) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.verified_outlined,
                      color: AppTokens.primary),
                  title: Text(a.$2),
                  subtitle: Text(
                      'File: assets/exercises/${a.$1}\nPenulis: Tim Chad_Routine • Lisensi: CC0 1.0'),
                ),
              )),
        ],
      ),
    );
  }
}
