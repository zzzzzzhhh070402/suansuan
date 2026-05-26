import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/pillar.dart';

class PillarColumn extends StatelessWidget {
  const PillarColumn({
    super.key,
    required this.pillar,
    this.highlighted = false,
  });

  final Pillar pillar;
  final bool highlighted;

  Color _elementColor(String element) {
    return switch (element) {
      '木' => AppLightColors.wood,
      '火' => AppLightColors.fire,
      '土' => AppLightColors.earth,
      '金' => AppLightColors.metal,
      '水' => AppLightColors.water,
      _ => Colors.grey,
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final stemColor = _elementColor(pillar.stemElement);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          pillar.label,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
          ),
        ),
        const SizedBox(height: 8),
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: highlighted
                ? stemColor.withValues(alpha: 0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
            border: highlighted
                ? Border.all(color: stemColor.withValues(alpha: 0.3))
                : null,
          ),
          child: Center(
            child: Text(
              pillar.heavenlyStem,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: highlighted ? stemColor : theme.colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          pillar.earthlyBranch,
          style: theme.textTheme.titleMedium?.copyWith(
            color: highlighted
                ? stemColor
                : theme.colorScheme.onSurface.withValues(alpha: 0.7),
          ),
        ),
        if (pillar.hiddenStems.isNotEmpty) ...[
          const SizedBox(height: 6),
          Wrap(
            spacing: 4,
            runSpacing: 4,
            alignment: WrapAlignment.center,
            children: pillar.hiddenStems.map((stem) {
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  stem,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
        if (pillar.tenGod != null) ...[
          const SizedBox(height: 4),
          Text(
            pillar.tenGod!,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
        if (pillar.nayin != null) ...[
          const SizedBox(height: 2),
          Text(
            pillar.nayin!,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.35),
              fontSize: 10,
            ),
          ),
        ],
      ],
    );
  }
}
