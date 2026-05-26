import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_spacing.dart';

class TarotHomeScreen extends StatelessWidget {
  const TarotHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('塔罗占卜', style: theme.textTheme.displayLarge),
          const SizedBox(height: 8),
          Text(
            '选择牌阵，默想您的问题',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          _spreadCard(
            context,
            '单张牌',
            '快速指引 · 每日一抽',
            () => context.pushNamed(RouteNames.tarotShuffle,
                pathParameters: {'spreadType': 'single'}),
          ),
          const SizedBox(height: AppSpacing.lg),
          _spreadCard(
            context,
            '三张牌',
            '过去 · 现在 · 未来',
            () => context.pushNamed(RouteNames.tarotShuffle,
                pathParameters: {'spreadType': 'three'}),
          ),
          const SizedBox(height: AppSpacing.lg),
          _spreadCard(
            context,
            '凯尔特十字',
            '全面解读 · 十张牌 · Premium',
            () => context.pushNamed(RouteNames.tarotShuffle,
                pathParameters: {'spreadType': 'celtic'}),
            locked: true,
          ),
        ],
      ),
    );
  }

  Widget _spreadCard(
    BuildContext context,
    String title,
    String subtitle,
    VoidCallback onTap, {
    bool locked = false,
  }) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.cardPadding),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.cardBorderRadius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                locked ? Icons.lock_outline : Icons.style_outlined,
                color: locked
                    ? theme.colorScheme.onSurface.withValues(alpha: 0.3)
                    : theme.colorScheme.primary,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.headlineMedium),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.3),
            ),
          ],
        ),
      ),
    );
  }
}
