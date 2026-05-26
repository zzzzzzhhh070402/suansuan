import 'palace.dart';
import 'transformation.dart';

class ZiweiChart {
  final String id;
  final String name;
  final List<Palace> palaces;
  final List<Transformation> transformations;
  final List<String> specialPatterns;
  final Palace? bodyPalace;
  final Palace? destinyPalace;

  const ZiweiChart({
    required this.id,
    required this.name,
    required this.palaces,
    this.transformations = const [],
    this.specialPatterns = const [],
    this.bodyPalace,
    this.destinyPalace,
  });

  factory ZiweiChart.fromJson(Map<String, dynamic> json) => ZiweiChart(
        id: json['id'] as String? ?? '',
        name: json['name'] as String? ?? '',
        palaces: (json['palaces'] as List<dynamic>?)
                ?.map((e) => Palace.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        transformations: (json['transformations'] as List<dynamic>?)
                ?.map(
                    (e) => Transformation.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        specialPatterns: (json['specialPatterns'] as List<dynamic>?)
                ?.map((e) => e as String)
                .toList() ??
            [],
      );
}
