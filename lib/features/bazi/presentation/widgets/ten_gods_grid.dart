import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../data/models/bazi_chart.dart';

class TenGodsGrid extends StatelessWidget {
  const TenGodsGrid({super.key, required this.chart});

  final BaziChart chart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tenGods = chart.pillars
        .where((p) => p.tenGod != null)
        .map((p) => p.tenGod!)
        .toList();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: '十神分布'),
          AppCard(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: tenGods.map((god) {
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color:
                        theme.colorScheme.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    god,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
