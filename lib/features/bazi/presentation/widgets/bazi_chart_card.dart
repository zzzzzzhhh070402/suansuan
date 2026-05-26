import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../data/models/bazi_chart.dart';
import 'pillar_column.dart';

class BaziChartCard extends StatelessWidget {
  const BaziChartCard({super.key, required this.chart});

  final BaziChart chart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (chart.name.isNotEmpty) ...[
            Text(
              chart.name,
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
          ],
          const SectionHeader(title: '四柱八字'),
          AppCard(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    PillarColumn(pillar: chart.yearPillar),
                    _divider(context),
                    PillarColumn(pillar: chart.monthPillar),
                    _divider(context),
                    PillarColumn(
                      pillar: chart.dayPillar,
                      highlighted: true,
                    ),
                    _divider(context),
                    PillarColumn(pillar: chart.hourPillar),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider(BuildContext context) {
    return Container(
      width: 1,
      height: 100,
      color: Theme.of(context)
          .colorScheme
          .onSurface
          .withValues(alpha: 0.08),
    );
  }
}
