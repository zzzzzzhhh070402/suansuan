import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_spacing.dart';

BoxDecoration cardDecoration({Color? color}) => BoxDecoration(
      color: color ?? AppLightColors.cardBg,
      borderRadius: BorderRadius.circular(AppSpacing.cardBorderRadius),
    );

BoxDecoration cardDecorationWithShadow({Color? color}) => BoxDecoration(
      color: color ?? AppLightColors.cardBg,
      borderRadius: BorderRadius.circular(AppSpacing.cardBorderRadius),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    );
