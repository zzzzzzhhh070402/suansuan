import '../../../../core/constants/five_elements.dart';

class ElementWeight {
  final FiveElement element;
  final double value;
  final double percentage;

  const ElementWeight({
    required this.element,
    required this.value,
    required this.percentage,
  });

  factory ElementWeight.fromJson(Map<String, dynamic> json) => ElementWeight(
        element: FiveElement.values.firstWhere(
          (e) => e.name == json['element'],
        ),
        value: (json['value'] as num).toDouble(),
        percentage: (json['percentage'] as num).toDouble(),
      );
}

class ElementBalance {
  final List<ElementWeight> weights;
  final String dominantElement;
  final String dayMasterStrength;

  const ElementBalance({
    required this.weights,
    required this.dominantElement,
    required this.dayMasterStrength,
  });

  factory ElementBalance.fromJson(Map<String, dynamic> json) => ElementBalance(
        weights: (json['weights'] as List<dynamic>)
            .map((e) => ElementWeight.fromJson(e as Map<String, dynamic>))
            .toList(),
        dominantElement: json['dominantElement'] as String? ?? '',
        dayMasterStrength: json['dayMasterStrength'] as String? ?? '',
      );
}
