import 'package:flutter/material.dart';

import '../../../app/theme/app_theme.dart';

class StepScaffold extends StatelessWidget {
  const StepScaffold({
    required this.summary,
    required this.body,
    required this.primaryLabel,
    required this.onPrimaryTap,
    required this.stepIndex,
    required this.totalSteps,
    super.key,
    this.showBack = false,
    this.showPrimary = true,
    this.onBackTap,
  });

  final String summary;
  final Widget body;
  final String primaryLabel;
  final VoidCallback onPrimaryTap;
  final int stepIndex;
  final int totalSteps;
  final bool showBack;
  final bool showPrimary;
  final VoidCallback? onBackTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _TopUtilityBar(stepIndex: stepIndex, totalSteps: totalSteps),
        _SummaryPill(summary: summary),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: body,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Row(
            children: [
              if (showBack)
                Expanded(
                  child: OutlinedButton(
                    onPressed: onBackTap,
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(54),
                      side: const BorderSide(color: AppColors.primary),
                      foregroundColor: AppColors.primary,
                    ),
                    child: const Text('Retour'),
                  ),
                ),
              if (showBack) const SizedBox(width: 10),
              if (showPrimary)
                Expanded(
                  child: FilledButton(
                    onPressed: onPrimaryTap,
                    child: Text(primaryLabel),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SummaryPill extends StatelessWidget {
  const _SummaryPill({required this.summary});

  final String summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const Icon(Icons.route, color: AppColors.primary, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              summary,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopUtilityBar extends StatelessWidget {
  const _TopUtilityBar({required this.stepIndex, required this.totalSteps});

  final int stepIndex;
  final int totalSteps;

  @override
  Widget build(BuildContext context) {
    final value = (stepIndex + 1) / totalSteps;
    return SafeArea(
      bottom: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: Column(
          children: [
            Row(
              children: [
                Text(
                  'Parcours d\'achat',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Spacer(),
                Text(
                  'Etape ${stepIndex + 1}/$totalSteps',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: value,
              minHeight: 6,
              borderRadius: BorderRadius.circular(999),
              backgroundColor: AppColors.border,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}
