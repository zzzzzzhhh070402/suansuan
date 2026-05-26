import '../../../../core/ai/deepseek_service.dart';
import '../../../../core/ai/prompts/bazi_prompts.dart';
import '../models/bazi_input.dart';
import '../models/bazi_chart.dart';
import '../models/bazi_report.dart';
import '../models/pillar.dart';
import '../models/element_balance.dart';
import '../models/luck_cycle.dart';

class BaziRemoteDataSource {
  final DeepSeekService _ai;

  BaziRemoteDataSource(this._ai);

  Future<BaziChart> getChart(BaziInput input) async {
    final userMessage = BaziPrompts.chartInputJson(
      year: input.birthDate.year,
      month: input.birthDate.month,
      day: input.birthDate.day,
      hour: input.birthHour,
      isLunar: input.isLunar,
      gender: input.gender.name,
      province: input.province,
      city: input.city,
    );

    final json = await _ai.chatJson(
      systemPrompt: BaziPrompts.calcSystem,
      userMessage: userMessage,
      temperature: 0.3, // Low temp for accuracy
    );

    return _parseChart(json, input);
  }

  Future<BaziReport> getReport(String chartId) async {
    // Reports are handled via AI interpretation prompts in the report screen
    // This returns a basic report; detailed AI reports are generated on-demand
    return BaziReport(id: chartId, chartId: chartId);
  }

  BaziChart _parseChart(Map<String, dynamic> json, BaziInput input) {
    final yp = json['yearPillar'] as Map<String, dynamic>? ?? {};
    final mp = json['monthPillar'] as Map<String, dynamic>? ?? {};
    final dp = json['dayPillar'] as Map<String, dynamic>? ?? {};
    final hp = json['hourPillar'] as Map<String, dynamic>? ?? {};

    return BaziChart(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: input.name ?? '',
      yearPillar: Pillar(
        label: '年柱',
        heavenlyStem: yp['heavenlyStem'] as String? ?? '',
        earthlyBranch: yp['earthlyBranch'] as String? ?? '',
        hiddenStems: (yp['hiddenStems'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
        tenGod: yp['tenGod'] as String?,
        nayin: yp['nayin'] as String?,
      ),
      monthPillar: Pillar(
        label: '月柱',
        heavenlyStem: mp['heavenlyStem'] as String? ?? '',
        earthlyBranch: mp['earthlyBranch'] as String? ?? '',
        hiddenStems: (mp['hiddenStems'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
        tenGod: mp['tenGod'] as String?,
        nayin: mp['nayin'] as String?,
      ),
      dayPillar: Pillar(
        label: '日柱',
        heavenlyStem: dp['heavenlyStem'] as String? ?? '',
        earthlyBranch: dp['earthlyBranch'] as String? ?? '',
        hiddenStems: (dp['hiddenStems'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
        tenGod: dp['tenGod'] as String?,
        nayin: dp['nayin'] as String?,
      ),
      hourPillar: Pillar(
        label: '时柱',
        heavenlyStem: hp['heavenlyStem'] as String? ?? '',
        earthlyBranch: hp['earthlyBranch'] as String? ?? '',
        hiddenStems: (hp['hiddenStems'] as List<dynamic>?)
                ?.map((e) => e.toString())
                .toList() ??
            [],
        tenGod: hp['tenGod'] as String?,
        nayin: hp['nayin'] as String?,
      ),
      elementBalance: _parseElementBalance(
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
      luckStartDate: DateTime.tryParse(
              json['luckStartDate'] as String? ?? '') ??
          DateTime.now(),
      embryoPalace: json['embryoPalace'] as String?,
      destinyPalace: json['destinyPalace'] as String?,
    );
  }

  ElementBalance _parseElementBalance(Map<String, dynamic> json) {
    final weights = (json['weights'] as List<dynamic>?)
            ?.map((e) {
              final m = e as Map<String, dynamic>;
              return ElementWeight(
                element: _parseElement(m['element'] as String? ?? ''),
                value: (m['value'] as num?)?.toDouble() ?? 0,
                percentage: (m['percentage'] as num?)?.toDouble() ?? 0,
              );
            })
            .toList() ??
        [];
    return ElementBalance(
      weights: weights,
      dominantElement: json['dominantElement'] as String? ?? '',
      dayMasterStrength: json['dayMasterStrength'] as String? ?? '',
    );
  }

  FiveElement _parseElement(String name) {
    return switch (name) {
      'wood' => FiveElement.wood,
      'fire' => FiveElement.fire,
      'earth' => FiveElement.earth,
      'metal' => FiveElement.metal,
      'water' => FiveElement.water,
      _ => FiveElement.earth,
    };
  }
}
