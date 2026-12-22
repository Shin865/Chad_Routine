import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_tokens.dart';
import '../../../core/widgets/state_views.dart';
import '../data/routine_repository.dart';

class SkipReasonOutcome {
  final String followUp; // 'reschedule' | 'swap' | 'skip_today'
  final SkipRuleAdvice advice;

  const SkipReasonOutcome({required this.followUp, required this.advice});
}

Future<SkipReasonOutcome?> showSkipReasonBottomSheet({
  required BuildContext context,
  required WidgetRef ref,
  required String dateKey,
  required String targetKind, // 'routine' | 'workout' | 'meal' | 'hydration'
  required String itemTitle,
  int? routineId,
}) {
  return showModalBottomSheet<SkipReasonOutcome>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppTokens.surface,
    shape: const RoundedRectangleBorder(
      borderRadius:
          BorderRadius.vertical(top: Radius.circular(AppTokens.radiusLg)),
    ),
    builder: (ctx) => _SkipReasonSheetContent(
      dateKey: dateKey,
      targetKind: targetKind,
      itemTitle: itemTitle,
      routineId: routineId,
    ),
  );
}

class _SkipReasonSheetContent extends ConsumerStatefulWidget {
  final String dateKey;
  final String targetKind;
  final String itemTitle;
  final int? routineId;

  const _SkipReasonSheetContent({
    required this.dateKey,
    required this.targetKind,
    required this.itemTitle,
    this.routineId,
  });

  @override
  ConsumerState<_SkipReasonSheetContent> createState() =>
      _SkipReasonSheetContentState();
}

class _SkipReasonSheetContentState
    extends ConsumerState<_SkipReasonSheetContent> {
  String? _selectedReason;
  String _painArea = 'bahu';
  String _rescheduleTime = '19:00';
  final _notesCtrl = TextEditingController();
  bool _saving = false;

  static const _painAreas = [
    'bahu',
    'punggung',
    'lutut',
    'pergelangan',
    'pinggul',
    'leher'
  ];

  @override
  void dispose() {
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit(String followUp) async {
    if (_selectedReason == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih satu alasan terlebih dahulu.')),
      );
      return;
    }

    setState(() => _saving = true);
    HapticFeedback.lightImpact();

    final advice =
        await ref.read(routineRepositoryProvider).evaluateAndRecordSkip(
              dateKey: widget.dateKey,
              routineId: widget.routineId,
              targetKind: widget.targetKind,
              itemTitle: widget.itemTitle,
              reason: _selectedReason!,
              followUp: followUp,
              newTimeIfReschedule:
                  followUp == 'reschedule' ? _rescheduleTime : null,
              painArea: _selectedReason == 'Nyeri/cedera' ? _painArea : null,
              notes: _notesCtrl.text.trim(),
            );

    if (!mounted) return;
    Navigator.pop(
      context,
      SkipReasonOutcome(followUp: followUp, advice: advice),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: AppTokens.spaceLg,
          right: AppTokens.spaceLg,
          top: AppTokens.spaceLg,
          bottom: MediaQuery.of(context).viewInsets.bottom + AppTokens.spaceLg,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Lewati: ${widget.itemTitle}',
                style: const TextStyle(
                  fontSize: AppTokens.fsSection,
                  fontWeight: FontWeight.w600,
                  color: AppTokens.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Pilih alasan (wajib) agar rencana disesuaikan tanpa menggandakan target esok hari.',
                style: TextStyle(
                    fontSize: AppTokens.fsSmall,
                    color: AppTokens.textSecondary),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: RoutineRepository.skipReasons.map((r) {
                  final selected = _selectedReason == r;
                  return ChoiceChip(
                    label: Text(r),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedReason = r),
                  );
                }).toList(),
              ),
              if (_selectedReason == 'Nyeri/cedera') ...[
                const SizedBox(height: 12),
                LabeledField(
                  label: 'Area nyeri/cedera',
                  child: DropdownButtonFormField<String>(
                    value: _painArea,
                    items: _painAreas
                        .map((a) => DropdownMenuItem(value: a, child: Text(a)))
                        .toList(),
                    onChanged: (v) => setState(() => _painArea = v ?? 'bahu'),
                  ),
                ),
              ],
              const SizedBox(height: 12),
              LabeledField(
                label: 'Catatan tambahan (opsional)',
                child: TextField(
                  controller: _notesCtrl,
                  decoration: const InputDecoration(
                      hintText: 'Tulis konteks singkat bila perlu'),
                ),
              ),
              const SizedBox(height: 12),
              LabeledField(
                label: 'Waktu baru jika dijadwalkan ulang',
                child: Row(
                  children: [
                    Text(_rescheduleTime,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: () async {
                        final picked = await showTimePicker(
                          context: context,
                          initialTime: const TimeOfDay(hour: 19, minute: 0),
                        );
                        if (picked != null) {
                          setState(() {
                            _rescheduleTime =
                                '${picked.hour.toString().padLeft(2, '0')}:${picked.minute.toString().padLeft(2, '0')}';
                          });
                        }
                      },
                      child: const Text('Pilih jam'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Tindak lanjut',
                style: TextStyle(
                    fontSize: AppTokens.fsBody, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: (_selectedReason == null || _saving)
                      ? null
                      : () => _submit('reschedule'),
                  child: const Text('Jadwalkan ulang ke jam dipilih'),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: (_selectedReason == null || _saving)
                          ? null
                          : () => _submit('swap'),
                      child: const Text('Ganti dengan yang lain'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: (_selectedReason == null || _saving)
                          ? null
                          : () => _submit('skip_today'),
                      child: const Text('Lewati saja hari ini'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
