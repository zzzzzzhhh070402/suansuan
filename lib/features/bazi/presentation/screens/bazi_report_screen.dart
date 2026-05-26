import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/paywall_banner.dart';

class BaziReportScreen extends StatelessWidget {
  const BaziReportScreen({super.key, required this.reportId});
  final String reportId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('详细报告')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _section(context, '性格分析',
                '命主戊土日主，敦厚诚实，重信守诺。'
                    '丙火偏印透干，思维敏捷，善于学习。'
                    '庚金食神透时，表达能力佳，有艺术天赋。'
                    '整体性格稳重中带有灵动，适合从事需要创造力的工作。'),
            _section(context, '事业运势',
                '命局食神生财，适合从事文化、教育、咨询、艺术类行业。'
                    '大运走北方水运时，财星得力，事业上佳。'
                    '宜选择金水行业，如金融、贸易、物流等。'),
            _section(context, '财运分析',
                '正财藏于日支，偏财透于时干，'
                    '正偏财俱有，一生财源不缺。'
                    '但日主身弱，不宜过分求财，'
                    '宜稳扎稳打，积少成多。'),
            _section(context, '婚姻家庭',
                '配偶宫辰土，藏戊乙癸。'
                    '配偶聪明能干，家庭观念强。'
                    '夫妻宫为比肩，需注意沟通方式，'
                    '避免固执己见影响感情。'),
            _section(context, '健康状况',
                '戊土日主，脾胃系统需多加注意。'
                    '寅月木旺克土，肝功能也需关注。'
                    '逢蛇年、马年火旺之时，'
                    '需注意心血管方面。'),
            const SizedBox(height: AppSpacing.xxxl),
            // Paywall for premium sections
            const PaywallBanner(
              message: '升级会员查看完整流年运势分析',
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _section(BuildContext context, String title, String content) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                height: 1.7,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
