import 'package:flutter/material.dart';
import '../../../../core/constants/celestial_stems_branches.dart';

class Pillar {
  final String label;
  final String heavenlyStem;
  final String earthlyBranch;
  final List<String> hiddenStems;
  final String? tenGod;
  final String? nayin;

  const Pillar({
    required this.label,
    required this.heavenlyStem,
    required this.earthlyBranch,
    this.hiddenStems = const [],
    this.tenGod,
    this.nayin,
  });

  String get stemElement =>
      CelestialStems.elementFor(heavenlyStem);
  String get branchElement =>
      EarthlyBranches.element[earthlyBranch] ?? '';
  String get stemYinYang =>
      CelestialStems.yinYangFor(heavenlyStem);

  factory Pillar.fromJson(Map<String, dynamic> json) => Pillar(
        label: json['label'] as String? ?? '',
        heavenlyStem: json['heavenlyStem'] as String? ?? '',
        earthlyBranch: json['earthlyBranch'] as String? ?? '',
        hiddenStems: (json['hiddenStems'] as List<dynamic>?)
                ?.map((e) => e as String)
                .toList() ??
            [],
        tenGod: json['tenGod'] as String?,
        nayin: json['nayin'] as String?,
      );
}
