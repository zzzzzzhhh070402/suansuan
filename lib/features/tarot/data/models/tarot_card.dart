class TarotCard {
  final String id;
  final String name;
  final String nameZh;
  final bool isMajorArcana;
  final int number;
  final String uprightMeaning;
  final String reversedMeaning;
  final String keywords;
  final String element;

  const TarotCard({
    required this.id,
    required this.name,
    required this.nameZh,
    required this.isMajorArcana,
    required this.number,
    this.uprightMeaning = '',
    this.reversedMeaning = '',
    this.keywords = '',
    this.element = '',
  });

  factory TarotCard.fromJson(Map<String, dynamic> json) => TarotCard(
        id: json['id'] as String? ?? '',
        name: json['name'] as String? ?? '',
        nameZh: json['nameZh'] as String? ?? '',
        isMajorArcana: json['isMajorArcana'] as bool? ?? false,
        number: json['number'] as int? ?? 0,
        uprightMeaning: json['uprightMeaning'] as String? ?? '',
        reversedMeaning: json['reversedMeaning'] as String? ?? '',
        keywords: json['keywords'] as String? ?? '',
        element: json['element'] as String? ?? '',
      );
}
