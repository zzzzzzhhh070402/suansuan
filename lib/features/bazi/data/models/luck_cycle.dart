class LuckCycle {
  final int ageStart;
  final int ageEnd;
  final String heavenlyStem;
  final String earthlyBranch;
  final String description;
  final bool isCurrent;

  const LuckCycle({
    required this.ageStart,
    required this.ageEnd,
    required this.heavenlyStem,
    required this.earthlyBranch,
    this.description = '',
    this.isCurrent = false,
  });

  String get label => '$heavenlyStem$earthlyBranch';
  String get ageRange => '$ageStart-$ageEnd岁';

  factory LuckCycle.fromJson(Map<String, dynamic> json) => LuckCycle(
        ageStart: json['ageStart'] as int? ?? 0,
        ageEnd: json['ageEnd'] as int? ?? 0,
        heavenlyStem: json['heavenlyStem'] as String? ?? '',
        earthlyBranch: json['earthlyBranch'] as String? ?? '',
        description: json['description'] as String? ?? '',
        isCurrent: json['isCurrent'] as bool? ?? false,
      );
}
