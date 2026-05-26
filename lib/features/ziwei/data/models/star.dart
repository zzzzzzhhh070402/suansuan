enum StarBrightness { miao, wang, de, li, ping, bu, xian }

extension StarBrightnessX on StarBrightness {
  String get label => switch (this) {
        StarBrightness.miao => '庙',
        StarBrightness.wang => '旺',
        StarBrightness.de => '得',
        StarBrightness.li => '利',
        StarBrightness.ping => '平',
        StarBrightness.bu => '不',
        StarBrightness.xian => '陷',
      };

  bool get isGood => switch (this) {
        StarBrightness.miao ||
        StarBrightness.wang ||
        StarBrightness.de =>
          true,
        _ => false,
      };
}

class Star {
  final String name;
  final bool isMajor;
  final StarBrightness brightness;
  final String? meaning;

  const Star({
    required this.name,
    required this.isMajor,
    this.brightness = StarBrightness.ping,
    this.meaning,
  });

  factory Star.fromJson(Map<String, dynamic> json) => Star(
        name: json['name'] as String? ?? '',
        isMajor: json['isMajor'] as bool? ?? false,
        brightness: StarBrightness.values.firstWhere(
          (e) => e.name == (json['brightness'] as String? ?? 'ping'),
          orElse: () => StarBrightness.ping,
        ),
        meaning: json['meaning'] as String?,
      );
}
