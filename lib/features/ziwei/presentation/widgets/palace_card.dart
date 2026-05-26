import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../data/models/palace.dart';
import '../../data/models/star.dart';

class PalaceCard extends StatelessWidget {
  const PalaceCard({
    super.key,
    required this.palace,
    this.onTap,
  });

  final Palace palace;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isFocused = palace.majorStars.isNotEmpty;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: palace.isBodyPalace
              ? theme.colorScheme.primary.withValues(alpha: 0.06)
              : theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.cardBorderRadius),
          border: Border.all(
            color: isFocused
                ? theme.colorScheme.primary.withValues(alpha: 0.15)
                : theme.colorScheme.onSurface.withValues(alpha: 0.06),
          ),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Palace name
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  palace.name,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    color: isFocused
                        ? theme.colorScheme.primary
                        : theme.colorScheme.onSurface,
                  ),
                ),
                if (palace.isBodyPalace) ...[
                  const SizedBox(width: 4),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Text(
                      '身',
                      style: TextStyle(
                        fontSize: 9,
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 2),
            // Stem + Branch
            Text(
              '${palace.heavenlyStem}${palace.earthlyBranch}',
              style: theme.textTheme.bodySmall?.copyWith(
                fontSize: 10,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.4),
              ),
            ),
            if (palace.majorStars.isNotEmpty) ...[
              const SizedBox(height: 4),
              ...palace.majorStars.map((star) => _starText(star, theme)),
            ],
            if (palace.minorStars.isNotEmpty) ...[
              const SizedBox(height: 2),
              ...palace.minorStars.take(4).map((s) {
                return Text(
                  s.name,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontSize: 8,
                    color: theme.colorScheme.onSurface
                        .withValues(alpha: 0.35),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                );
              }),
            ],
          ],
        ),
      ),
    );
  }

  Widget _starText(Star star, ThemeData theme) {
    return Text(
      star.name,
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: star.brightness.isGood
            ? theme.colorScheme.primary
            : theme.colorScheme.error.withValues(alpha: 0.7),
      ),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }
}
