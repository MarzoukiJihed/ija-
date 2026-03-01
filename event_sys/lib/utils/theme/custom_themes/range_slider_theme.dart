import 'package:event_sys/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class ERangeSliderTheme {
  ERangeSliderTheme._();

  static SliderThemeData lightRangeSliderTheme = SliderThemeData(
    valueIndicatorColor: EColors.buttonPrimary
  );

  static SliderThemeData darkRangeSliderTheme = SliderThemeData(
    valueIndicatorColor: EColors.buttonPrimary,
    thumbColor: EColors.buttonPrimary,
    valueIndicatorShape: PaddleSliderValueIndicatorShape(),
    valueIndicatorTextStyle: TextStyle(
      color: EColors.white
    ),
    showValueIndicator: ShowValueIndicator.always,
    activeTrackColor: EColors.buttonPrimary,
    
    rangeThumbShape: const RoundRangeSliderThumbShape(
      disabledThumbRadius: 4.0,
      enabledThumbRadius: 8.0,
    )
  );
}