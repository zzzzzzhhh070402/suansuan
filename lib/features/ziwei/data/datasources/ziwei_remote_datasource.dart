import '../../../../core/ai/deepseek_service.dart';
import '../../../../core/ai/prompts/ziwei_prompts.dart';
import '../../../bazi/data/models/bazi_input.dart';
import '../models/ziwei_chart.dart';
import '../models/palace.dart';
import '../models/star.dart';
import '../models/transformation.dart';

class ZiweiRemoteDataSource {
  final DeepSeekService _ai;

  ZiweiRemoteDataSource(this._ai);

  Future<ZiweiChart> getChart(BaziInput input) async {
    final userMessage = ZiweiPrompts.chartInputJson(
      year: input.birthDate.year,
      month: input.birthDate.month,
      day: input.birthDate.day,
      hour: input.birthHour,
      isLunar: input.isLunar,
      gender: input.gender.name,
    );

    final json = await _ai.chatJson(
      systemPrompt: ZiweiPrompts.calcSystem,
      userMessage: userMessage,
      temperature: 0.3,
      maxTokens: 8192,
    );

    return _parseChart(json, input);
  }

  ZiweiChart _parseChart(Map<String, dynamic> json, BaziInput input) {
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
      name: input.name ?? '',
      palaces: palaces,
      transformations: transformations,
      specialPatterns: patterns,
    );
  }
}
