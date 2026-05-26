import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/loading_widget.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../widgets/bazi_chart_card.dart';
import '../widgets/element_balance_chart.dart';
import '../widgets/ten_gods_grid.dart';
import '../widgets/luck_cycle_timeline.dart';
import '../widgets/report_section_card.dart';
import '../../data/models/bazi_chart.dart';
import '../../data/models/pillar.dart';
import '../../data/models/element_balance.dart';
import '../../data/models/luck_cycle.dart';
import '../../../../core/constants/five_elements.dart';

class BaziResultScreen extends StatelessWidget {
  const BaziResultScreen({super.key, required this.chartId});

  final String chartId;

  /// Parse chart from AI-generated JSON (passed via route extra)
  static BaziChart _parseFromJson(Map<String, dynamic> json) {
    final yp = json['yearPillar'] as Map<String, dynamic>? ?? {};
    final mp = json['monthPillar'] as Map<String, dynamic>? ?? {};
    final dp = json['dayPillar'] as Map<String, dynamic>? ?? {};
    final hp = json['hourPillar'] as Map<String, dynamic>? ?? {};

    Pillar _pillar(String label, Map<String, dynamic> p) => Pillar(
          label: label,
          heavenlyStem: p['heavenlyStem'] as String? ?? '',
          earthlyBranch: p['earthlyBranch'] as String? ?? '',
          hiddenStems: (p['hiddenStems'] as List<dynamic>?)
                  ?.map((e) => e.toString())
                  .toList() ??
              [],
          tenGod: p['tenGod'] as String?,
          nayin: p['nayin'] as String?,
        );

    return BaziChart(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: '',
      yearPillar: _pillar('年柱', yp),
      monthPillar: _pillar('月柱', mp),
      dayPillar: _pillar('日柱', dp),
      hourPillar: _pillar('时柱', hp),
      elementBalance: _parseBalance(
          json['elementBalance'] as Map<String, dynamic>? ?? {}),
      pattern: json['pattern'] as String? ?? '',
      favorableGods: json['favorableGods'] as String? ?? '',
      unfavorableGods: json['unfavorableGods'] as String? ?? '',
      luckCycles: (json['luckCycles'] as List<dynamic>?)
              ?.map((e) => LuckCycle(
                    ageStart: (e as Map)['ageStart'] as int? ?? 0,
                    ageEnd: e['ageEnd'] as int? ?? 0,
                    heavenlyStem: e['heavenlyStem'] as String? ?? '',
                    earthlyBranch: e['earthlyBranch'] as String? ?? '',
                    description: e['description'] as String? ?? '',
                    isCurrent: e['isCurrent'] as bool? ?? false,
                  ))
              .toList() ??
          [],
      luckStartAge: json['luckStartAge'] as int? ?? 0,
      luckStartDate:
          DateTime.tryParse(json['luckStartDate'] as String? ?? '') ??
              DateTime.now(),
      embryoPalace: json['embryoPalace'] as String?,
      destinyPalace: json['destinyPalace'] as String?,
    );
  }

  static ElementBalance _parseBalance(Map<String, dynamic> json) {
    return ElementBalance(
      weights: (json['weights'] as List<dynamic>?)
              ?.map((e) {
                final m = e as Map;
                return ElementWeight(
                  element: _parseElement(m['element'] as String? ?? ''),
                  value: (m['value'] as num?)?.toDouble() ?? 0,
                  percentage: (m['percentage'] as num?)?.toDouble() ?? 0,
                );
              })
              .toList() ??
          [],
      dominantElement: json['dominantElement'] as String? ?? '',
      dayMasterStrength: json['dayMasterStrength'] as String? ?? '',
    );
  }

  static FiveElement _parseElement(String name) => switch (name) {
        'wood' => FiveElement.wood,
        'fire' => FiveElement.fire,
        'earth' => FiveElement.earth,
        'metal' => FiveElement.metal,
        'water' => FiveElement.water,
        _ => FiveElement.earth,
      };

  @override
  Widget build(BuildContext context) {
    // Get AI-generated data from route extra, or use placeholder
    final state = GoRouterState.of(context);
    final extra = state.extra;
    final chart = extra is Map<String, dynamic>
        ? _parseFromJson(extra)
        : _parseFromJson({
            'yearPillar': {'heavenlyStem': '甲', 'earthlyBranch': '子',
              'hiddenStems': ['癸'], 'tenGod': '正印', 'nayin': '海中金'},
            'monthPillar': {'heavenlyStem': '丙', 'earthlyBranch': '寅',
              'hiddenStems': ['甲','丙','戊'], 'tenGod': '比肩', 'nayin': '炉中火'},
            'dayPillar': {'heavenlyStem': '戊', 'earthlyBranch': '辰',
              'hiddenStems': ['戊','乙','癸'], 'tenGod': '日主', 'nayin': '大林木'},
            'hourPillar': {'heavenlyStem': '庚', 'earthlyBranch': '午',
              'hiddenStems': ['丁','己'], 'tenGod': '食神', 'nayin': '路旁土'},
            'elementBalance': {'weights': [], 'dominantElement': '土',
              'dayMasterStrength': '身旺'},
            'pattern': '加载中...', 'favorableGods': '-', 'unfavorableGods': '-',
            'luckCycles': [], 'luckStartAge': 0,
            'luckStartDate': DateTime.now().toIso8601String(),
          });

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('八字命盘'),
          bottom: const TabBar(
            tabs: [
              Tab(text: '命盘'),
              Tab(text: '大运'),
              Tab(text: '分析'),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.bookmark_outline),
              tooltip: '保存',
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.share_outlined),
              tooltip: '分享',
              onPressed: () {},
            ),
          ],
        ),
        body: TabBarView(
          children: [
            _ChartTab(chart: chart),
            _LuckTab(chart: chart),
            _ReportTab(
              chart: chart,
              onUpgrade: () =>
                  context.pushNamed(RouteNames.membership),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChartTab extends StatelessWidget {
  const _ChartTab({required this.chart});
  final BaziChart chart;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.sectionGap),
          BaziChartCard(chart: chart),
          const SizedBox(height: AppSpacing.sectionGap),
          // Pattern & favorable gods
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding),
            child: Row(
              children: [
                Expanded(
                  child: AppCard(
                    child: Column(
                      children: [
                        Text(
                          '格局',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurface
                                    .withValues(alpha: 0.4),
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          chart.pattern,
                          style: Theme.of(context)
                              .textTheme
                              .headlineLarge
                              ?.copyWith(
                                color:
                                    Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppCard(
                    child: Column(
                      children: [
                        Text(
                          '喜用神',
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurface
                                    .withValues(alpha: 0.4),
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          chart.favorableGods,
                          style: Theme.of(context)
                              .textTheme
                              .headlineLarge
                              ?.copyWith(
                                color:
                                    Theme.of(context).colorScheme.secondary,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.sectionGap),
          ElementBalanceChart(elementBalance: chart.elementBalance),
          const SizedBox(height: AppSpacing.sectionGap),
          TenGodsGrid(chart: chart),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _LuckTab extends StatelessWidget {
  const _LuckTab({required this.chart});
  final BaziChart chart;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.sectionGap),
          LuckCycleTimeline(chart: chart),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}

class _ReportTab extends StatelessWidget {
  const _ReportTab({required this.chart, this.onUpgrade});
  final BaziChart chart;
  final VoidCallback? onUpgrade;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.sectionGap),
          ReportSectionCard(
            title: '格局分析',
            content: '此命局为${chart.pattern}。'
                '日主戊土生于寅月，木旺土虚，'
                '得年柱甲子水木相生，时柱庚金泄秀。'
                '身弱喜印比，用神取火土，'
                '忌神为木金。',
            isFree: true,
          ),
          ReportSectionCard(
            title: '喜用神详解',
            content: null,
            isFree: false,
            onUpgrade: onUpgrade,
          ),
          ReportSectionCard(
            title: '性格特征',
            content: '戊土日主，为人敦厚诚实，'
                '重信守诺，处事稳重。'
                '月干透丙火偏印，思维敏捷，'
                '有创造力，但有时思虑过多。'
                '食神透时柱，善于表达，'
                '有艺术天赋。',
            isFree: true,
          ),
          ReportSectionCard(
            title: '事业财运',
            content: null,
            isFree: false,
            onUpgrade: onUpgrade,
          ),
          ReportSectionCard(
            title: '婚姻感情',
            content: '日支辰土为配偶宫，'
                '辰中藏戊乙癸，乙木正官为夫星（女命）/ '
                '正财为妻星（男命）。'
                '日主坐比肩，配偶性格独立坚强，'
                '夫妻相处需互相包容。',
            isFree: true,
          ),
          ReportSectionCard(
            title: '健康运势',
            content: null,
            isFree: false,
            onUpgrade: onUpgrade,
          ),
          ReportSectionCard(
            title: '2026运势',
            content: null,
            isFree: false,
            onUpgrade: onUpgrade,
          ),
          const SizedBox(height: AppSpacing.xxxl),
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenPadding),
            child: AppButton.primary(
              label: '升级会员解锁完整报告',
              onPressed: onUpgrade ?? () {},
            ),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
