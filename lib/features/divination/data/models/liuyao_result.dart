import 'hexagram.dart';

class LiuYaoResult {
  final List<LineType> lines;
  final Hexagram primaryHexagram;
  final Hexagram? transformedHexagram;
  final List<int> changingLineIndices;
  final String analysis;

  const LiuYaoResult({
    required this.lines,
    required this.primaryHexagram,
    this.transformedHexagram,
    this.changingLineIndices = const [],
    this.analysis = '',
  });

  bool get hasChangingLines => changingLineIndices.isNotEmpty;

  factory LiuYaoResult.fromJson(Map<String, dynamic> json) => LiuYaoResult(
        lines: (json['lines'] as List<dynamic>?)
                ?.map((e) => LineType.values.firstWhere(
                    (lt) => lt.name == e,
                    orElse: () => LineType.youngYang))
                .toList() ??
            [],
        primaryHexagram: Hexagram(
          number: json['primaryNumber'] as int? ?? 0,
          name: json['primaryName'] as String? ?? '',
          symbol: json['primarySymbol'] as String? ?? '',
          judgement: json['primaryJudgement'] as String? ?? '',
        ),
        transformedHexagram: json['transformedNumber'] != null
            ? Hexagram(
                number: json['transformedNumber'] as int,
                name: json['transformedName'] as String? ?? '',
                symbol: json['transformedSymbol'] as String? ?? '',
                judgement: json['transformedJudgement'] as String? ?? '',
              )
            : null,
        changingLineIndices:
            (json['changingLineIndices'] as List<dynamic>?)
                    ?.map((e) => e as int)
                    .toList() ??
                [],
        analysis: json['analysis'] as String? ?? '',
      );
}
