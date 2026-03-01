import 'package:event_sys/utils/constants/colors.dart';
import 'package:flutter/material.dart';

class ETextFormFieldTheme{
  ETextFormFieldTheme._();

  static InputDecorationTheme lightInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: Colors.grey,
    suffixIconColor: Colors.grey,
    labelStyle: const TextStyle().copyWith(fontSize: 14.0, color: EColors.black),
    hintStyle: const TextStyle().copyWith(fontSize: 14.0, color: Colors.grey),
    errorStyle: const TextStyle().copyWith(
      fontStyle: FontStyle.normal, 
      fontSize: 12.0,
      color: EColors.error
    ),
    focusColor: EColors.primary.withAlpha(50),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide.none,
    ),
    filled: true,
    fillColor: Colors.grey[100],
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(15),
      //borderSide: const BorderSide(width: 2.0, color: EColors.primary),
      borderSide: BorderSide.none,
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(width: 2.0, color: EColors.primary),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(width: 2.0, color: EColors.error),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(width: 2.0, color: EColors.warning),
    ),
  );

  static InputDecorationTheme darkInputDecorationTheme = InputDecorationTheme(
    errorMaxLines: 3,
    prefixIconColor: Colors.grey,
    suffixIconColor: Colors.grey,
    filled: true,
    fillColor: EColors.darkContainer,
    labelStyle: const TextStyle().copyWith(fontSize: 14.0, color: EColors.white),
    hintStyle: const TextStyle().copyWith(fontSize: 14.0, color: EColors.darkgrey),
    errorStyle: const TextStyle().copyWith(
      fontStyle: FontStyle.normal, 
      fontWeight: FontWeight.w100,
      fontSize: 12.0,
      color: EColors.error
    ),
    floatingLabelStyle: const TextStyle().copyWith(color: Colors.white.withValues(alpha: 0.8)),
    border: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(15),
      borderSide: BorderSide.none,
    ),
    enabledBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(15),
      //borderSide: const BorderSide(width: 2.0, color: EColors.primary),
      borderSide: BorderSide.none,
    ),
    focusedBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(width: 2.0, color: EColors.primary),
    ),
    errorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(width: 2.0, color: EColors.error),
    ),
    focusedErrorBorder: const OutlineInputBorder().copyWith(
      borderRadius: BorderRadius.circular(15),
      borderSide: const BorderSide(width: 2.0, color: EColors.warning),
    ),
  );
    
}