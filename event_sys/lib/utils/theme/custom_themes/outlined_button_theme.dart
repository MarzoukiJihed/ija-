import 'package:event_sys/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class EOutlinedButtonTheme {
  EOutlinedButtonTheme._();

  static final lightOutlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      elevation: 0,
      backgroundColor: EColors.primary.withAlpha(25),
      foregroundColor: EColors.primary,
      side: const BorderSide(color: Colors.transparent),
      textStyle: const TextStyle(
        fontSize: 16,
        color: EColors.primary,
        fontWeight: FontWeight.w600,
      ),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      )
    ),
  );

  static final darkOutlinedButtonTheme = OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      elevation: 0,
      backgroundColor: EColors.primary.withAlpha(25),
      foregroundColor: EColors.primary,
      side: const BorderSide(color: Colors.transparent),
      textStyle: const TextStyle(
        fontSize: 16,
        color: EColors.primary,
        fontWeight: FontWeight.w600,
      ),
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      )
    ),
  );
}