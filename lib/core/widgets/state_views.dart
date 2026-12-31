import 'package:flutter/material.dart';
import '../theme/app_tokens.dart';

/// Loading state (§11): tata letak datar dengan batang abu ukuran sebenarnya, tanpa shimmer.
class LoadingStateView extends StatelessWidget {
  final String message;
  const LoadingStateView({super.key, this.message = 'Memuat data'});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: message,
      child: Padding(
        padding: const EdgeInsets.all(AppTokens.spaceLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 24,
              width: 180,
              decoration: BoxDecoration(
                color: AppTokens.raised,
                borderRadius: BorderRadius.circular(AppTokens.radiusSm),
              ),
            ),
            const SizedBox(height: AppTokens.spaceMd),
            for (int i = 0; i < 3; i++) ...[
              Container(
                height: 48,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: AppTokens.raised,
                  borderRadius: BorderRadius.circular(AppTokens.radiusControl),
                ),
              ),
              const SizedBox(height: AppTokens.spaceSm),
            ],
          ],
        ),
      ),
    );
  }
}

/// Error state (§11): di dalam blok yang gagal, satu kalimat + kapan data terakhir baik + tombol "Coba lagi".
class ErrorStateView extends StatelessWidget {
  final String message;
  final String? lastGoodTime;
  final VoidCallback? onRetry;

  const ErrorStateView({
    super.key,
    required this.message,
    this.lastGoodTime,
    this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      decoration: BoxDecoration(
        color: AppTokens.surface,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        border: Border.all(color: AppTokens.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              const Icon(Icons.error_outline,
                  size: 18, color: AppTokens.negative),
              const SizedBox(width: AppTokens.spaceSm),
              Expanded(
                child: Text(
                  lastGoodTime != null
                      ? '$message Data terakhir baik: $lastGoodTime.'
                      : message,
                  style: const TextStyle(
                    fontSize: AppTokens.fsBody,
                    color: AppTokens.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          if (onRetry != null) ...[
            const SizedBox(height: AppTokens.spaceSm),
            TextButton(
              onPressed: onRetry,
              child: const Text('Coba lagi'),
            ),
          ],
        ],
      ),
    );
  }
}

/// Empty state (§11): bingkai + header tetap + satu kalimat dalam kotak putus-putus/border, tanpa ilustrasi/emoji.
class EmptyStateView extends StatelessWidget {
  final IconData? icon;
  final String title;
  final String subtitle;
  final Widget? action;

  const EmptyStateView({
    super.key,
    this.icon,
    required this.title,
    required this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppTokens.spaceLg),
      decoration: BoxDecoration(
        color: AppTokens.surface,
        borderRadius: BorderRadius.circular(AppTokens.radiusMd),
        border: Border.all(color: AppTokens.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: AppTokens.fsSection,
              fontWeight: FontWeight.w600,
              color: AppTokens.textPrimary,
            ),
          ),
          const SizedBox(height: AppTokens.spaceSm),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: AppTokens.ground,
              borderRadius: BorderRadius.circular(AppTokens.radiusControl),
              border: Border.all(color: AppTokens.controlBorder),
            ),
            child: Text(
              subtitle,
              style: const TextStyle(
                fontSize: AppTokens.fsBody,
                color: AppTokens.textSecondary,
              ),
            ),
          ),
          if (action != null) ...[
            const SizedBox(height: AppTokens.spaceMd),
            action!,
          ],
        ],
      ),
    );
  }
}

/// Label di atas field (§8.1): 14/500, jarak 8px, tanpa floating label.
class LabeledField extends StatelessWidget {
  final String label;
  final Widget child;
  const LabeledField({super.key, required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: AppTokens.fsBody,
            fontWeight: FontWeight.w500,
            color: AppTokens.textPrimary,
          ),
        ),
        const SizedBox(height: AppTokens.spaceSm),
        child,
      ],
    );
  }
}

/// Pill status (§7.6): tinggi 20-24px, pale tint + teks gelap sewarna, nowrap.
class StatusPill extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color textColor;
  final IconData? icon;

  const StatusPill({
    super.key,
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.icon,
  });

  factory StatusPill.positive(String label) => StatusPill(
        label: label,
        backgroundColor: AppTokens.successBg,
        textColor: AppTokens.successInk,
        icon: Icons.check,
      );

  factory StatusPill.negative(String label) => StatusPill(
        label: label,
        backgroundColor: AppTokens.dangerBg,
        textColor: AppTokens.dangerInk,
        icon: Icons.error_outline,
      );

  factory StatusPill.warning(String label) => StatusPill(
        label: label,
        backgroundColor: AppTokens.warningBg,
        textColor: AppTokens.warning,
        icon: Icons.info_outline,
      );

  factory StatusPill.neutral(String label) => StatusPill(
        label: label,
        backgroundColor: AppTokens.raised,
        textColor: AppTokens.textPrimary,
      );

  factory StatusPill.accent(String label) => StatusPill(
        label: label,
        backgroundColor: AppTokens.dataHueTint,
        textColor: AppTokens.dataHue,
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppTokens.radiusSm),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(
              fontSize: AppTokens.fsMin,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}

/// Badge sumber data: actual | estimated | user-entered | AI-estimated | reference
class DataSourceBadge extends StatelessWidget {
  final String source;
  const DataSourceBadge({super.key, required this.source});

  @override
  Widget build(BuildContext context) {
    return switch (source) {
      'actual' => StatusPill.positive('Aktual'),
      'reference' => StatusPill.accent('Referensi'),
      'user_entered' || 'user-entered' => StatusPill.neutral('Input pengguna'),
      'ai_estimated' || 'AI-estimated' => StatusPill.warning('AI-estimated'),
      _ => StatusPill.neutral('Estimasi'),
    };
  }
}

/// Tanda produk sederhana: persegi membulat gelap (#1E1E1E) dengan simbol garis
/// pulse/ritme lime (#B6F26D) — bukan huruf di kotak hitam.
class ProductMark extends StatelessWidget {
  const ProductMark({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'ChadRoutine',
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: AppTokens.raised,
          borderRadius: BorderRadius.circular(AppTokens.radiusSm),
          border: Border.all(color: AppTokens.border),
        ),
        child: const Icon(
          Icons.show_chart_rounded,
          size: 18,
          color: AppTokens.dataHue,
        ),
      ),
    );
  }
}
