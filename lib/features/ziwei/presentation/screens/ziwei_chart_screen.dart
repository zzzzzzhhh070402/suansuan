import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../data/models/ziwei_chart.dart';
import '../../data/models/palace.dart';
import '../../data/models/star.dart';
import '../../data/models/transformation.dart';
import '../widgets/ziwei_grid_widget.dart';

class ZiweiChartScreen extends StatelessWidget {
  const ZiweiChartScreen({super.key, required this.chartId});
  final String chartId;

  static ZiweiChart _parseFromJson(Map<String, dynamic> json) {
    final palaces = (json['palaces'] as List<dynamic>?)
            ?.map((e) {
              final p = e as Map<String, dynamic>;
              return Palace(
                name: p['name'] as String? ?? '',
                heavenlyStem: p['heavenlyStem'] as String? ?? '',
                earthlyBranch: p['earthlyBranch'] as String? ?? '',
                majorStars: (p['majorStars'] as List<dynamic>?)
                        ?.map((s) {
                          final sm = s as Map<String, dynamic>;
                          return Star(
                            name: sm['name'] as String? ?? '',
                            isMajor: sm['isMajor'] as bool? ?? false,
                            brightness: StarBrightness.values.firstWhere(
                              (b) =>
                                  b.name ==
                                  (sm['brightness'] as String? ?? 'ping'),
                              orElse: () => StarBrightness.ping,
                            ),
                          );
                        })
                        .toList() ??
                    [],
                minorStars: (p['minorStars'] as List<dynamic>?)
                        ?.map((s) {
                          final sm = s as Map<String, dynamic>;
                          return Star(
                            name: sm['name'] as String? ?? '',
                            isMajor: sm['isMajor'] as bool? ?? false,
                            brightness: StarBrightness.ping,
                          );
                        })
                        .toList() ??
                    [],
                isBodyPalace: p['isBodyPalace'] as bool? ?? false,
                index: p['index'] as int? ?? 0,
              );
            })
            .toList() ??
        [];

    final transformations = (json['transformations'] as List<dynamic>?)
            ?.map((e) {
              final t = e as Map<String, dynamic>;
              return Transformation(
                type: t['type'] as String? ?? '',
                star: t['star'] as String? ?? '',
                palace: t['palace'] as String? ?? '',
                description: t['description'] as String?,
              );
            })
            .toList() ??
        [];

    final patterns = (json['specialPatterns'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        [];

    return ZiweiChart(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: '',
      palaces: palaces,
      transformations: transformations,
      specialPatterns: patterns,
    );
  }

  static ZiweiChart get _demoChart {
    final palaces = <Palace>[
      const Palace(
          name: '命宫', heavenlyStem: '甲', earthlyBranch: '子',
          majorStars: [Star(name: '紫微', isMajor: true, brightness: StarBrightness.miao)],
          minorStars: [Star(name: '文昌', isMajor: false), Star(name: '铃星', isMajor: false)],
          index: 0),
      const Palace(name: '父母宫', heavenlyStem: '乙', earthlyBranch: '丑',
          majorStars: [Star(name: '天机', isMajor: true, brightness: StarBrightness.wang)],
          index: 1),
      const Palace(name: '福德宫', heavenlyStem: '丙', earthlyBranch: '寅',
          minorStars: [Star(name: '文曲', isMajor: false)], index: 2),
      const Palace(name: '田宅宫', heavenlyStem: '丁', earthlyBranch: '卯',
          majorStars: [Star(name: '太阳', isMajor: true, brightness: StarBrightness.miao)],
          index: 3),
      const Palace(name: '官禄宫', heavenlyStem: '戊', earthlyBranch: '辰',
          majorStars: [Star(name: '武曲', isMajor: true, brightness: StarBrightness.wang),
            Star(name: '天府', isMajor: true, brightness: StarBrightness.miao)],
          minorStars: [Star(name: '左辅', isMajor: false)],
          index: 4),
      const Palace(name: '交友宫', heavenlyStem: '己', earthlyBranch: '巳',
          majorStars: [Star(name: '天同', isMajor: true, brightness: StarBrightness.de)],
          index: 5),
      const Palace(name: '迁移宫', heavenlyStem: '庚', earthlyBranch: '午',
          majorStars: [Star(name: '廉贞', isMajor: true, brightness: StarBrightness.li),
            Star(name: '七杀', isMajor: true, brightness: StarBrightness.wang)],
          index: 6),
      const Palace(name: '疾厄宫', heavenlyStem: '辛', earthlyBranch: '未', index: 7),
      const Palace(name: '财帛宫', heavenlyStem: '壬', earthlyBranch: '申',
          majorStars: [Star(name: '太阴', isMajor: true, brightness: StarBrightness.miao)],
          minorStars: [Star(name: '右弼', isMajor: false)],
          index: 8),
      const Palace(name: '子女宫', heavenlyStem: '癸', earthlyBranch: '酉',
          majorStars: [Star(name: '贪狼', isMajor: true, brightness: StarBrightness.ping)],
          index: 9),
      const Palace(name: '夫妻宫', heavenlyStem: '甲', earthlyBranch: '戌',
          majorStars: [Star(name: '巨门', isMajor: true, brightness: StarBrightness.xian)],
          minorStars: [Star(name: '天魁', isMajor: false), Star(name: '陀罗', isMajor: false)],
          index: 10),
      const Palace(name: '兄弟宫', heavenlyStem: '乙', earthlyBranch: '亥',
          majorStars: [Star(name: '天相', isMajor: true, brightness: StarBrightness.wang)],
          index: 11, isBodyPalace: true),
    ];

    final transformations = [
      const Transformation(type: '化禄', star: '廉贞', palace: '迁移宫',
          description: '外出有贵人相助，远行得利'),
      const Transformation(type: '化权', star: '武曲', palace: '官禄宫',
          description: '事业上有决策力和执行力'),
      const Transformation(type: '化科', star: '太阴', palace: '财帛宫',
          description: '理财有方，财运稳定增长'),
      const Transformation(type: '化忌', star: '巨门', palace: '夫妻宫',
          description: '感情中易有口舌是非'),
    ];

    return ZiweiChart(
      id: 'demo',
      name: '',
      palaces: palaces,
      transformations: transformations,
      specialPatterns: ['君臣庆会', '日月并明'],
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = GoRouterState.of(context);
    final extra = state.extra;
    final chart = extra is Map<String, dynamic>
        ? _parseFromJson(extra)
        : _demoChart;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('紫微命盘'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark_outline),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: AppSpacing.lg),
            // 12 palaces grid
            ZiweiGridWidget(
              palaces: chart.palaces,
              onPalaceTap: (palace) {
                context.pushNamed(
                  RouteNames.ziweiPalaceDetail,
                  pathParameters: {
                    'chartId': chart.id,
                    'palaceId': palace.index.toString(),
                  },
                  extra: palace,
                );
              },
            ),
            const SizedBox(height: AppSpacing.sectionGap),
            // Four transformations
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenPadding),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(title: '四化星'),
                  Row(
                    children: chart.transformations.map((t) {
                      return Expanded(
                        child: Container(
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.surface,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            children: [
                              Text(
                                t.type,
                                style: theme.textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: _transformationColor(t.type),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                t.star,
                                style: theme.textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sectionGap),
            // Special patterns
            if (chart.specialPatterns.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionHeader(title: '特殊格局'),
                    AppCard(
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: chart.specialPatterns.map((p) {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            decoration: BoxDecoration(
                              color: AppLightColors.premium
                                  .withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              p,
                              style:
                                  theme.textTheme.bodyMedium?.copyWith(
                                color: AppLightColors.premium,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Color _transformationColor(String type) {
    return switch (type) {
      '化禄' => AppLightColors.wood,
      '化权' => AppLightColors.fire,
      '化科' => AppLightColors.water,
      '化忌' => AppLightColors.earth,
      _ => Colors.grey,
    };
  }
}
