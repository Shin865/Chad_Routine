import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_tokens.dart';
import '../../routine/data/routine_notification_scheduler.dart';
import '../data/backup_service.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  RoutineNotificationConfig _notifConfig = const RoutineNotificationConfig();
  bool _exactAlarmAllowed = false;

  @override
  void initState() {
    super.initState();
    Future.microtask(() async {
      final scheduler = ref.read(routineNotificationSchedulerProvider);
      final cfg = await scheduler.loadConfig();
      final exact = await scheduler.canScheduleExactAlarms();
      if (mounted) {
        setState(() {
          _notifConfig = cfg;
          _exactAlarmAllowed = exact;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final backup = ref.read(backupServiceProvider);
    final scheduler = ref.read(routineNotificationSchedulerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan, Backup & Keamanan')),
      body: ListView(
        padding: const EdgeInsets.all(AppTokens.spaceLg),
        children: [
          Card(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SwitchListTile(
                  title: const Text('Pengingat rutinitas'),
                  subtitle: Text(
                    'Kirim notifikasi ${_notifConfig.leadMinutes} menit sebelum jadwal rutinitas. '
                    '${_exactAlarmAllowed ? 'Alarm tepat diizinkan.' : 'Mode tidak-tepat (izin alarm tepat belum aktif; beberapa vendor HP seperti Xiaomi dapat menunda notifikasi saat hemat baterai).'}',
                  ),
                  value: _notifConfig.enabled,
                  onChanged: (v) async {
                    final next = RoutineNotificationConfig(
                      enabled: v,
                      leadMinutes: _notifConfig.leadMinutes,
                    );
                    await scheduler.saveConfig(next);
                    if (v) {
                      await scheduler.requestPermissionIfNeeded();
                    }
                    if (mounted) setState(() => _notifConfig = next);
                  },
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Row(
                    children: [
                      const Text('Jarak waktu: ',
                          style: TextStyle(fontSize: AppTokens.fsSmall)),
                      for (final m in const [5, 10, 15]) ...[
                        const SizedBox(width: 6),
                        ChoiceChip(
                          label: Text('$m mnt'),
                          selected: _notifConfig.leadMinutes == m,
                          onSelected: (_) async {
                            final next = RoutineNotificationConfig(
                              enabled: _notifConfig.enabled,
                              leadMinutes: m,
                            );
                            await scheduler.saveConfig(next);
                            if (mounted) setState(() => _notifConfig = next);
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.download_outlined),
                  title: const Text('Ekspor Food Diary ke CSV'),
                  subtitle:
                      const Text('Simpan riwayat makan lokal dalam format CSV'),
                  onTap: () async {
                    final csv = await backup.exportFoodDiaryCsv();
                    final path = await backup.saveCsvToDocuments(
                        'food_diary_export.csv', csv);
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('CSV disimpan di: $path')),
                      );
                    }
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.backup_outlined),
                  title: const Text('Buat Backup JSON Tervalidasi'),
                  subtitle: const Text(
                      'Simpan & salin JSON backup dengan checksum SHA-256'),
                  onTap: () async {
                    final jsonStr = await backup.createBackupJson();
                    final path = await backup.saveCsvToDocuments(
                        'chad_routine_backup.json', jsonStr);
                    await Clipboard.setData(ClipboardData(text: jsonStr));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text(
                                'Backup disimpan ($path) & disalin ke clipboard.')),
                      );
                    }
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.restore_outlined),
                  title: const Text('Restore dari Backup JSON'),
                  subtitle: const Text(
                      'Validasi skema & checksum sebelum menimpa data'),
                  onTap: () => _showRestoreDialog(context, backup),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: const Text('Atur / Hapus PIN Kunci Aplikasi'),
                  subtitle: const Text(
                      'Hash SHA-256 disimpan di FlutterSecureStorage'),
                  onTap: () => _showPinDialog(context, backup),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.delete_forever_outlined,
                      color: AppTokens.danger),
                  title: const Text('Hapus Semua Data',
                      style: TextStyle(color: AppTokens.danger)),
                  subtitle: const Text('Memerlukan konfirmasi ganda'),
                  onTap: () => _confirmDeleteAll(context, backup),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showRestoreDialog(BuildContext context, BackupService backup) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Restore Backup JSON'),
        content: TextField(
          controller: ctrl,
          maxLines: 6,
          decoration:
              const InputDecoration(hintText: 'Tempel isi JSON backup di sini'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              try {
                await backup.restoreFromBackupJson(ctrl.text);
                if (ctx.mounted) {
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Restore berhasil!')),
                  );
                }
              } catch (e) {
                if (ctx.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content:
                            Text('Restore dibatalkan (data lama aman): $e')),
                  );
                }
              }
            },
            child: const Text('Validasi & Restore'),
          ),
        ],
      ),
    );
  }

  void _showPinDialog(BuildContext context, BackupService backup) {
    final ctrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Kunci PIN Aplikasi'),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          obscureText: true,
          decoration: const InputDecoration(
              labelText: 'Masukkan PIN baru (kosongkan untuk hapus)'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () async {
              if (ctrl.text.trim().isEmpty) {
                await backup.clearPin();
              } else {
                await backup.setPin(ctrl.text.trim());
              }
              if (ctx.mounted) Navigator.pop(ctx);
            },
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }

  void _confirmDeleteAll(BuildContext context, BackupService backup) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi 1/2: Hapus Semua Data?'),
        content: const Text(
            'Semua profil, diary makanan, latihan, hidrasi, dan progres akan dihapus permanen.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              showDialog(
                context: context,
                builder: (ctx2) => AlertDialog(
                  title: const Text('Konfirmasi 2/2: Anda Yakin?'),
                  content: const Text('Tindakan ini tidak dapat dibatalkan.'),
                  actions: [
                    TextButton(
                        onPressed: () => Navigator.pop(ctx2),
                        child: const Text('Batal')),
                    FilledButton(
                      style: FilledButton.styleFrom(
                          backgroundColor: AppTokens.danger),
                      onPressed: () async {
                        await backup.deleteAllUserData();
                        if (ctx2.mounted) {
                          Navigator.pop(ctx2);
                          context.go('/onboarding');
                        }
                      },
                      child: const Text('Ya, Hapus Permanen'),
                    ),
                  ],
                ),
              );
            },
            child: const Text('Lanjutkan'),
          ),
        ],
      ),
    );
  }
}
