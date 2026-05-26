import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_button.dart';

class MembershipScreen extends StatelessWidget {
  const MembershipScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('会员中心')),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        children: [
          const SizedBox(height: 20),
          Icon(
            Icons.diamond_outlined,
            size: 48,
            color: AppLightColors.premium,
          ),
          const SizedBox(height: 16),
          Text(
            '命理阁 Premium',
            textAlign: TextAlign.center,
            style: theme.textTheme.displayLarge,
          ),
          const SizedBox(height: 8),
          Text(
            '解锁全部命理分析功能',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          _featureRow(context, '完整八字分析报告'),
          _featureRow(context, '紫微斗数十二宫详解'),
          _featureRow(context, '合婚匹配分析'),
          _featureRow(context, '奇门遁甲排盘'),
          _featureRow(context, '凯尔特十字塔罗牌阵'),
          _featureRow(context, '无限次排盘与保存'),
          const SizedBox(height: AppSpacing.xxxl),
          const AppButton.primary(
            label: '立即订阅',
            onPressed: null,
          ),
          const SizedBox(height: 12),
          AppButton.outline(
            label: '恢复购买',
            onPressed: () {},
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _featureRow(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: AppLightColors.success, size: 20),
          const SizedBox(width: 12),
          Text(text, style: Theme.of(context).textTheme.bodyLarge),
        ],
      ),
    );
  }
}
