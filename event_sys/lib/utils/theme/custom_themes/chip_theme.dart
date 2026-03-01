import 'package:event_sys/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class EChipTheme {
  EChipTheme._();

  static ChipThemeData lightChipTheme = ChipThemeData(
    disabledColor: Colors.grey.withValues(alpha: 0.4),
    labelStyle: const TextStyle(
      color: EColors.buttonPrimary,
    ),
    secondaryLabelStyle: TextStyle(
      color: EColors.white,
    ),
    selectedColor: EColors.primary,
    padding: const EdgeInsets.all(8.0),
    checkmarkColor: Colors.white,
    backgroundColor: EColors.buttonPrimary.withAlpha(1),
    side: const BorderSide(color: EColors.buttonDisable),
  );

  static ChipThemeData darkChipTheme = ChipThemeData(
    disabledColor: Colors.grey.withValues(alpha: 0.4),
    labelStyle: const TextStyle(
      color: Colors.white,
    ),
    selectedColor: EColors.primary,
    padding: const EdgeInsets.all(8.0),
    checkmarkColor: Colors.white,
    
  );
}