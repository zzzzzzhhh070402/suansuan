enum LineType { youngYang, youngYin, oldYang, oldYin }

extension LineTypeX on LineType {
  bool get isYang => this == LineType.youngYang || this == LineType.oldYang;
  bool get isChanging => this == LineType.oldYang || this == LineType.oldYin;

  String get symbol => switch (this) {
        LineType.youngYang => '⚊',
        LineType.youngYin => '⚋',
        LineType.oldYang => '⚊○',
        LineType.oldYin => '⚋×',
      };

  String get label => switch (this) {
        LineType.youngYang => '少阳',
        LineType.youngYin => '少阴',
        LineType.oldYang => '老阳',
        LineType.oldYin => '老阴',
      };
}

class Hexagram {
  final int number;
  final String name;
  final String symbol;
  final String judgement;
  final List<String> lineTexts;
  final String element;
  final String palace;

  const Hexagram({
    required this.number,
    required this.name,
    required this.symbol,
    required this.judgement,
    this.lineTexts = const [],
    this.element = '',
    this.palace = '',
  });
}
