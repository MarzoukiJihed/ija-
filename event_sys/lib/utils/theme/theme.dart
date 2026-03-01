import 'package:event_sys/utils/constants/colors.dart';
import 'package:event_sys/utils/theme/custom_themes/range_slider_theme.dart';
import 'package:flutter/material.dart';
import 'custom_themes/appbar_theme.dart';
import 'custom_themes/text_theme.dart';

import 'custom_themes/textfield_theme.dart';
import 'custom_themes/outlined_button_theme.dart';
import 'custom_themes/elevated_button_theme.dart';
import 'custom_themes/chip_theme.dart';
import 'custom_themes/checkbox_theme.dart';
import 'custom_themes/bottom_sheet_theme.dart';

/// this class contains all the themes for the app
/// and every individual component existing in the app
/// each component is a class that contains all the properties of that component
/// 
/// the reason why we are using this approach is to make the code more readable and maintainable
/// alse it makes it easier to change the theme of the app depending on the device's theme
/// 
/// ligth theme is the default theme for the app
/// dark theme is the theme for the app when the device's theme is dark
/// 
/// ctrl + click on the theme to see the theme data for more details
/// 
/// you can add the light and dark theme of any component u add as a new one easily with the help of this architecture
/// by creating a separate dart file specifically for it and from there u can customize it as what fits your needs
class ETheme{
  ETheme._();

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.light,
    primaryColor: EColors.primary,
    scaffoldBackgroundColor: Colors.white,
    textTheme: ETextTheme.lightTextTheme,
    chipTheme: EChipTheme.lightChipTheme,
    checkboxTheme: ECheckboxTheme.lightCheckboxTheme,
    elevatedButtonTheme: EElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: EOutlinedButtonTheme.lightOutlinedButtonTheme,
    bottomSheetTheme: EBottomSheetTheme.lightBottomSheetTheme,
    inputDecorationTheme: ETextFormFieldTheme.lightInputDecorationTheme,
    appBarTheme: EAppBarTheme.lightAppBarTheme,
    sliderTheme: ERangeSliderTheme.lightRangeSliderTheme
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: 'Poppins',
    brightness: Brightness.dark,
    primaryColor: EColors.primary,
    scaffoldBackgroundColor: Colors.black,
    textTheme: ETextTheme.darkTextTheme,
    chipTheme: EChipTheme.darkChipTheme,
    checkboxTheme: ECheckboxTheme.darkCheckboxTheme,
    elevatedButtonTheme: EElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: EOutlinedButtonTheme.darkOutlinedButtonTheme,
    bottomSheetTheme: EBottomSheetTheme.darkBottomSheetTheme,
    inputDecorationTheme: ETextFormFieldTheme.darkInputDecorationTheme,
    appBarTheme: EAppBarTheme.darkAppBarTheme,
    sliderTheme: ERangeSliderTheme.darkRangeSliderTheme
  );
}