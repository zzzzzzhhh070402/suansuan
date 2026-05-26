import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../data/models/luck_cycle.dart';
import '../../data/models/bazi_chart.dart';

class LuckCycleTimeline extends StatelessWidget {
  const LuckCycleTimeline({super.key, required this.chart});

  final BaziChart chart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: '大运排盘',
            action: '起运: ${chart.luckStartAge}岁',
          ),
          SizedBox(
            height: 80,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: chart.luckCycles.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final cycle = chart.luckCycles[index];
                return _cycleCard(context, cycle, theme);
              },
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          if (chart.luckCycles.any((c) => c.isCurrent)) ...[
            _currentCycleDetail(context, theme),
          ],
        ],
      ),
    );
  }

  Widget _cycleCard(BuildContext context, LuckCycle cycle, ThemeData theme) {
    return Container(
      width: 90,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cycle.isCurrent
            ? theme.colorScheme.primary.withValues(alpha: 0.08)
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: cycle.isCurrent
            ? Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.3))
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            cycle.label,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: cycle.isCurrent ? theme.colorScheme.primary : null,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            cycle.ageRange,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _currentCycleDetail(BuildContext context, ThemeData theme) {
    final current = chart.luckCycles.firstWhere((c) => c.isCurrent);
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '当前大运 · ${current.label}  ${current.ageRange}',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          if (current.description.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              current.description,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                height: 1.6,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
