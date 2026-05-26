class BaziReport {
  final String id;
  final String chartId;
  final String? personality;
  final String? career;
  final String? wealth;
  final String? marriage;
  final String? health;
  final String? annual2026;

  const BaziReport({
    required this.id,
    required this.chartId,
    this.personality,
    this.career,
    this.wealth,
    this.marriage,
    this.health,
    this.annual2026,
  });

  bool get hasAnyContent =>
      personality != null ||
      career != null ||
      wealth != null ||
      marriage != null ||
      health != null;

  factory BaziReport.fromJson(Map<String, dynamic> json) => BaziReport(
        id: json['id'] as String? ?? '',
        chartId: json['chartId'] as String? ?? '',
        personality: json['personality'] as String?,
        career: json['career'] as String?,
        wealth: json['wealth'] as String?,
        marriage: json['marriage'] as String?,
        health: json['health'] as String?,
        annual2026: json['annual2026'] as String?,
      );
}
