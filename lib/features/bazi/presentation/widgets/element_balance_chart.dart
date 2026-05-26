import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/constants/five_elements.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../data/models/element_balance.dart';

class ElementBalanceChart extends StatelessWidget {
  const ElementBalanceChart({super.key, required this.elementBalance});

  final ElementBalance elementBalance;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: '五行能量'),
          AppCard(
            child: Column(
              children: [
                SizedBox(
                  height: 200,
                  child: RadarChart(
                    RadarChartData(
                      radarBorderData: BorderSide(
                        color: theme.colorScheme.onSurface
                            .withValues(alpha: 0.1),
                      ),
                      titlePositionPercentageOffset: 0.2,
                      titleTextStyle:
                          theme.textTheme.bodySmall ?? const TextStyle(),
                      getTitle: (index, angle) {
                        final labels = ['木', '火', '土', '金', '水'];
                        return RadarChartTitle(text: labels[index]);
                      },
                      dataSets: [
                        RadarDataSet(
                          fillColor: theme.colorScheme.primary
                              .withValues(alpha: 0.15),
                          borderColor: theme.colorScheme.primary,
                          entryRadius: 3,
                          dataEntries: elementBalance.weights.map((w) {
                            return RadarEntry(value: w.percentage);
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ...elementBalance.weights.map((w) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 20,
                          child: Text(
                            w.element.label,
                            style: theme.textTheme.bodySmall,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: w.percentage / 100,
                              minHeight: 8,
                              backgroundColor: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.06),
                              valueColor: AlwaysStoppedAnimation(
                                w.element.color,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 36,
                          child: Text(
                            '${w.percentage.toStringAsFixed(0)}%',
                            style: theme.textTheme.bodySmall,
                            textAlign: TextAlign.right,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
                const SizedBox(height: 8),
                Text(
                  '日主旺衰: ${elementBalance.dayMasterStrength}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
