import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_spacing.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.screenPadding),
      children: [
        const SizedBox(height: 20),
        // User info
        Container(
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
              CircleAvatar(
                radius: 28,
                backgroundColor:
                    theme.colorScheme.primary.withValues(alpha: 0.1),
                child: Icon(Icons.person,
                    color: theme.colorScheme.primary, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('点击登录', style: theme.textTheme.headlineMedium),
                    const SizedBox(height: 4),
                    Text(
                      '登录后保存您的排盘记录',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface
                            .withValues(alpha: 0.5),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.3)),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        // Membership
        Container(
          padding: const EdgeInsets.all(AppSpacing.cardPadding),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF2C2C2E), Color(0xFF3A3A3C)],
            ),
            borderRadius: BorderRadius.circular(AppSpacing.cardBorderRadius),
          ),
          child: Row(
            children: [
              const Icon(Icons.diamond_outlined, color: Color(0xFFFFD54F), size: 24),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '命理阁 Premium',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '解锁全部命理分析',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () => context.pushNamed(RouteNames.membership),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD54F),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    '立即升级',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        // My records
        _sectionTitle(context, '我的记录'),
        const SizedBox(height: 8),
        _listTile(context, '八字记录', Icons.calendar_month_outlined,
            () => context.pushNamed(RouteNames.history,
                pathParameters: {'type': 'bazi'})),
        _listTile(context, '紫微记录', Icons.nightlight_round,
            () => context.pushNamed(RouteNames.history,
                pathParameters: {'type': 'ziwei'})),
        _listTile(context, '占卜记录', Icons.auto_awesome_outlined,
            () => context.pushNamed(RouteNames.history,
                pathParameters: {'type': 'divination'})),
        _listTile(context, '塔罗记录', Icons.style_outlined,
            () => context.pushNamed(RouteNames.history,
                pathParameters: {'type': 'tarot'})),
        const SizedBox(height: AppSpacing.sectionGap),
        // Settings
        _sectionTitle(context, '设置'),
        const SizedBox(height: 8),
        _listTile(
            context, '账号与安全', Icons.security_outlined,
            () => context.pushNamed(RouteNames.settings)),
        _listTile(
            context, '关于命理阁', Icons.info_outline,
            () => context.pushNamed(RouteNames.about)),
        const SizedBox(height: 32),
      ],
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 4),
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: Theme.of(context)
                  .colorScheme
                  .onSurface
                  .withValues(alpha: 0.4),
              fontWeight: FontWeight.w500,
            ),
      ),
    );
  }

  Widget _listTile(
      BuildContext context, String title, IconData icon, VoidCallback onTap) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 4),
        padding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(title, style: theme.textTheme.titleMedium),
            ),
            Icon(Icons.chevron_right,
                size: 18,
                color: theme.colorScheme.onSurface.withValues(alpha: 0.3)),
          ],
        ),
      ),
    );
  }
}
