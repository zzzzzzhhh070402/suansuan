import 'pillar.dart';
import 'element_balance.dart';
import 'luck_cycle.dart';

class BaziChart {
  final String id;
  final String name;
  final Pillar yearPillar;
  final Pillar monthPillar;
  final Pillar dayPillar;
  final Pillar hourPillar;
  final ElementBalance elementBalance;
  final String pattern;
  final String favorableGods;
  final String unfavorableGods;
  final List<LuckCycle> luckCycles;
  final int luckStartAge;
  final DateTime luckStartDate;
  final String? embryoPalace;
  final String? destinyPalace;

  const BaziChart({
    required this.id,
    required this.name,
    required this.yearPillar,
    required this.monthPillar,
    required this.dayPillar,
    required this.hourPillar,
    required this.elementBalance,
    required this.pattern,
    required this.favorableGods,
    required this.unfavorableGods,
    required this.luckCycles,
    required this.luckStartAge,
    required this.luckStartDate,
    this.embryoPalace,
    this.destinyPalace,
  });

  List<Pillar> get pillars =>
      [yearPillar, monthPillar, dayPillar, hourPillar];

  factory BaziChart.fromJson(Map<String, dynamic> json) => BaziChart(
        id: json['id'] as String? ?? '',
        name: json['name'] as String? ?? '',
        yearPillar: Pillar.fromJson(json['yearPillar'] as Map<String, dynamic>),
        monthPillar:
            Pillar.fromJson(json['monthPillar'] as Map<String, dynamic>),
        dayPillar: Pillar.fromJson(json['dayPillar'] as Map<String, dynamic>),
        hourPillar:
            Pillar.fromJson(json['hourPillar'] as Map<String, dynamic>),
        elementBalance: ElementBalance.fromJson(
            json['elementBalance'] as Map<String, dynamic>),
        pattern: json['pattern'] as String? ?? '',
        favorableGods: json['favorableGods'] as String? ?? '',
        unfavorableGods: json['unfavorableGods'] as String? ?? '',
        luckCycles: (json['luckCycles'] as List<dynamic>?)
                ?.map(
                    (e) => LuckCycle.fromJson(e as Map<String, dynamic>))
                .toList() ??
            [],
        luckStartAge: json['luckStartAge'] as int? ?? 0,
        luckStartDate: json['luckStartDate'] != null
            ? DateTime.parse(json['luckStartDate'] as String)
            : DateTime.now(),
        embryoPalace: json['embryoPalace'] as String?,
        destinyPalace: json['destinyPalace'] as String?,
      );
}
