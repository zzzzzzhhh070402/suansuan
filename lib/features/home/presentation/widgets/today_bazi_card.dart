import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/section_header.dart';

class TodayBaziCard extends StatelessWidget {
  const TodayBaziCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final now = DateTime.now();
    // Placeholder — in production this comes from the API
    const stems = ['甲', '乙', '丙', '丁', '戊', '己', '庚', '辛', '壬', '癸'];
    const branches = ['子', '丑', '寅', '卯', '辰', '巳', '午', '未', '申', '酉', '戌', '亥'];

    final yStem = stems[(now.year - 4) % 10];
    final yBranch = branches[(now.year - 4) % 12];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: '今日日柱'),
          AppCard(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _pillar(context, '年', yStem, yBranch),
                    _buildDivider(context),
                    _pillar(context, '月', '–', '–'),
                    _buildDivider(context),
                    _pillar(context, '日', '–', '–', highlight: true),
                    _buildDivider(context),
                    _pillar(context, '时', '–', '–'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _pillar(BuildContext context, String label, String stem, String branch,
      {bool highlight = false}) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: highlight
                ? theme.colorScheme.primary.withValues(alpha: 0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: highlight
                ? Border.all(
                    color: theme.colorScheme.primary.withValues(alpha: 0.3))
                : null,
          ),
          child: Center(
            child: Text(
              stem,
              style: theme.textTheme.headlineLarge?.copyWith(
                color: highlight
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurface,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          branch,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: highlight
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurface.withValues(alpha: 0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildDivider(BuildContext context) {
    return Container(
      width: 1,
      height: 64,
      color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08),
    );
  }
}
