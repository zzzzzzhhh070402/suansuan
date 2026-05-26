class Transformation {
  final String type; // 化禄, 化权, 化科, 化忌
  final String star;
  final String palace;
  final String? description;

  const Transformation({
    required this.type,
    required this.star,
    required this.palace,
    this.description,
  });

  factory Transformation.fromJson(Map<String, dynamic> json) => Transformation(
        type: json['type'] as String? ?? '',
        star: json['star'] as String? ?? '',
        palace: json['palace'] as String? ?? '',
        description: json['description'] as String?,
      );
}
