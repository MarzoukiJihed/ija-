import 'package:flutter/material.dart';

class EColors{

  //E basic colors
  static const Color primary = Color(0xFF7E28F5);
  static const Color secondary = Color(0xFFFFE24B);
  static const Color accent = Color(0xFFB0C7FF);

  //Gradient colors
  static const Gradient linearGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF4E0FC5), // Darker shade of primary
      Color(0xFF7E28F5), // Primary color
      Color(0xFF9D4FF7), // Lighter shade of primary
    ],
  ); 

  static const Gradient chatbotGradient = LinearGradient(
    colors: [
      Color(0xFF28C2F5), // electric cyan / teal
      Color(0xFF7E28F5), // your original purple
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  //Text colors
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF6C757D);
  static const Color textWhite = Colors.white;

  //Background colors
  static const Color light = Color(0xFFF6F6F6);
  static const Color dark = Color(0xFF272727);
  static const Color primaryBg = Color(0xFFF3F5FF);

  //Background container colors
  static const Color lightContainer = Color(0xFFF6F6F6);
  
  //black but noticable on black background
  static const Color darkContainer = Color(0xFF272727);

  //Button colors
  static const Color buttonPrimary = primary;
  static const Color buttonSecondary = Color(0xFF6C757D);
  static const Color buttonDisable = Color.fromARGB(128, 143, 63, 255);

  //Border colors
  static const Color borderPrimary = Color(0xFFD9D9D9);
  static const Color borderSecondary = Color(0xFFE6E6E6);

  //Error and validation colors
  static const Color error = Color(0xFFD32F2F);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00);
  static const Color info = Color(0xFF1976D2);

  //Neutral Shades
  static const Color black = Color(0xFF232323);
  static const Color darkergrey = Color(0xFF4F4F4F);
  static const Color darkgrey = Color(0xFF939393);
  static const Color grey = Color(0xFFE0E0E0);
  static const Color softgrey = Color(0xFFF4F4F4);
  static const Color lightergrey = Color(0xFFF9F9F9);
  static const Color white = Color(0xFFFFFFFF);
}