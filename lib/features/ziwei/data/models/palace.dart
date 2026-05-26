import 'star.dart';

class Palace {
  final String name;
  final String heavenlyStem;
  final String earthlyBranch;
  final List<Star> majorStars;
  final List<Star> minorStars;
  final bool isBodyPalace;
  final String? status;
  final int index;

  const Palace({
    required this.name,
    required this.heavenlyStem,
    required this.earthlyBranch,
    this.majorStars = const [],
    this.minorStars = const [],
    this.isBodyPalace = false,
    this.status,
    required this.index,
  });

  factory Palace.fromJson(Map<String, dynamic> json) => Palace(
        name: json['name'] as String? ?? '',
        heavenlyStem: json['heavenlyStem'] as String? ?? '',
        earthlyBranch: json['earthlyBranch'] as String? ?? '',
        majorStars: (json['majorStars'] as List<dynamic>?)
                ?.map((e) => Star.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        minorStars: (json['minorStars'] as List<dynamic>?)
                ?.map((e) => Star.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        isBodyPalace: json['isBodyPalace'] as bool? ?? false,
        status: json['status'] as String?,
        index: json['index'] as int? ?? 0,
      );
}
