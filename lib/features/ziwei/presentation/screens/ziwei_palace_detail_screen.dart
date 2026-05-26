import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../data/models/palace.dart';
import '../../data/models/star.dart';

class ZiweiPalaceDetailScreen extends StatelessWidget {
  const ZiweiPalaceDetailScreen({
    super.key,
    required this.chartId,
    required this.palaceId,
  });

  final String chartId;
  final String palaceId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final extra = GoRouterState.of(context).extra;
    final palace = extra is Palace ? extra : null;

    // Fallback to demo if no data passed
    final displayName = palace?.name ?? '命宫';
    final stem = palace?.heavenlyStem ?? '甲';
    final branch = palace?.earthlyBranch ?? '子';
    final majorStars = palace?.majorStars ?? [];
    final minorStars = palace?.minorStars ?? [];
    final isBodyPalace = palace?.isBodyPalace ?? false;

    // Calculate three-side four-direction palaces
    final index = palace?.index ?? 0;
    final oppositeIdx = (index + 6) % 12;
    final leftIdx = (index + 4) % 12;
    final rightIdx = (index + 8) % 12;
    const palaceNames = [
      '命宫', '兄弟宫', '夫妻宫', '子女宫', '财帛宫', '疾厄宫',
      '迁移宫', '交友宫', '官禄宫', '田宅宫', '福德宫', '父母宫',
    ];

    return Scaffold(
      appBar: AppBar(title: Text('$displayName详解')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Palace info
            AppCard(
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Center(
                      child: Text(
                        '$stem$branch',
                        style: theme.textTheme.displayMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              '$displayName · $stem${branch}宫',
                              style: theme.textTheme.headlineMedium,
                            ),
                            if (isBodyPalace) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: theme.colorScheme.secondary
                                      .withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: Text('身宫',
                                    style: theme.textTheme.labelSmall?.copyWith(
                                        color: theme.colorScheme.secondary,
                                        fontWeight: FontWeight.w600)),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '三方四正: ${palaceNames[oppositeIdx]}、'
                          '${palaceNames[leftIdx]}、${palaceNames[rightIdx]}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sectionGap),
            // Major stars
            if (majorStars.isNotEmpty) ...[
              Text('主星', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 12),
              ...majorStars.map(
                  (star) => _starDetailCard(context, star, theme)),
              const SizedBox(height: AppSpacing.sectionGap),
            ],
            // Minor stars
            if (minorStars.isNotEmpty) ...[
              Text('辅星', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 12),
              AppCard(
                child: Column(
                  children: minorStars.map((star) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary
                                  .withValues(alpha: 0.3),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(star.name, style: theme.textTheme.titleMedium),
                          const Spacer(),
                          Text(
                            star.isMajor ? '主星' : '辅星',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.4),
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: AppSpacing.sectionGap),
            ],
            // Interpretation - build from actual star data
            Text('宫位解读', style: theme.textTheme.headlineMedium),
            const SizedBox(height: 12),
            AppCard(
              child: Text(
                _buildInterpretation(
                    displayName, majorStars, minorStars, stem, branch),
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                  height: 1.7,
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  String _buildInterpretation(String palaceName, List<Star> majorStars,
      List<Star> minorStars, String stem, String branch) {
    final buf = StringBuffer();
    buf.write('$palaceName为$stem$branch宫，');

    if (palaceName == '命宫') {
      buf.write('命之根本，主一生运势基调。');
    } else if (palaceName == '财帛宫') {
      buf.write('主一生财运和理财能力。');
    } else if (palaceName == '官禄宫') {
      buf.write('主事业成就和社会地位。');
    } else if (palaceName == '夫妻宫') {
      buf.write('主婚姻感情和配偶状况。');
    } else if (palaceName == '迁移宫') {
      buf.write('主外出运势和社交能力。');
    } else {
      buf.write('此宫对命主有重要影响。');
    }

    if (majorStars.isNotEmpty) {
      final starNames = majorStars.map((s) {
        final bLabel = s.brightness.label;
        return '${s.name}($bLabel)';
      }).join('、');
      buf.write('主星$starNames坐守。');
    }

    if (minorStars.isNotEmpty) {
      final auxNames = minorStars.map((s) => s.name).join('、');
      buf.write('辅星$auxNames会照。');
    }

    if (majorStars.isEmpty && minorStars.isEmpty) {
      buf.write('本宫无星，需参看对宫及三方。');
    } else {
      buf.write('需结合三方四正及四化飞星综合分析。');
    }

    return buf.toString();
  }

  Widget _starDetailCard(
      BuildContext context, Star star, ThemeData theme) {
    final brightnessColor = star.brightness.isGood
        ? theme.colorScheme.primary
        : theme.colorScheme.error;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: brightnessColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    star.brightness.label,
                    style: TextStyle(
                      color: brightnessColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  star.name,
                  style: theme.textTheme.headlineMedium,
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.onSurface
                        .withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    star.isMajor ? '主星' : '辅星',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onSurface
                          .withValues(alpha: 0.4),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '${star.name}属阴/阳，五行属X。'
              '在${star.brightness.label}位时，'
              '力量${star.brightness.isGood ? '强' : '弱'}，'
              '主......',
              style: theme.textTheme.bodyMedium?.copyWith(
                color:
                    theme.colorScheme.onSurface.withValues(alpha: 0.6),
                height: 1.6,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
