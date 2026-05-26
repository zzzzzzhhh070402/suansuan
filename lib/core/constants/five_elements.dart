import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

enum FiveElement { wood, fire, earth, metal, water }

extension FiveElementX on FiveElement {
  String get label => switch (this) {
        FiveElement.wood => '木',
        FiveElement.fire => '火',
        FiveElement.earth => '土',
        FiveElement.metal => '金',
        FiveElement.water => '水',
      };

  Color get color => switch (this) {
        FiveElement.wood => AppLightColors.wood,
        FiveElement.fire => AppLightColors.fire,
        FiveElement.earth => AppLightColors.earth,
        FiveElement.metal => AppLightColors.metal,
        FiveElement.water => AppLightColors.water,
      };

  FiveElement? get generates => switch (this) {
        FiveElement.wood => FiveElement.fire,
        FiveElement.fire => FiveElement.earth,
        FiveElement.earth => FiveElement.metal,
        FiveElement.metal => FiveElement.water,
        FiveElement.water => FiveElement.wood,
      };

  FiveElement? get overcomes => switch (this) {
        FiveElement.wood => FiveElement.earth,
        FiveElement.fire => FiveElement.metal,
        FiveElement.earth => FiveElement.water,
        FiveElement.metal => FiveElement.wood,
        FiveElement.water => FiveElement.fire,
      };
}
