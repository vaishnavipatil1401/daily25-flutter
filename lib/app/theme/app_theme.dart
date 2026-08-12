import 'package:flutter/material.dart';

abstract final class AppColors {
  static const rose = Color(0xFFE95078);
  static const roseDark = Color(0xFFD93466);
  static const blush = Color(0xFFF7F1ED);
  static const surface = Color(0xFFFFFDFC);
  static const ink = Color(0xFF171317);
  static const muted = Color(0xFF817B7D);
  static const line = Color(0xFFE9E2DE);
  static const green = Color(0xFF32C78A);
  static const blue = Color(0xFF5CA9DE);
  static const amber = Color(0xFFF1B548);
}

abstract final class AppSpace {
  static const xs = 6.0, sm = 10.0, md = 16.0, lg = 24.0, xl = 32.0;
}

abstract final class AppRadii {
  static const pill = 999.0, card = 20.0, profile = 26.0;
}

final appTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: AppColors.blush,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.rose,
    primary: AppColors.rose,
    surface: AppColors.surface,
  ),
  fontFamily: 'Arial',
  textTheme: const TextTheme(
    headlineMedium: TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.w800,
      letterSpacing: -.5,
    ),
    titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
    titleMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
    bodyMedium: TextStyle(fontSize: 14, height: 1.35),
    labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
  ).apply(bodyColor: AppColors.ink, displayColor: AppColors.ink),
  navigationBarTheme: const NavigationBarThemeData(
    backgroundColor: Colors.white,
    indicatorColor: Colors.transparent,
    height: 72,
    labelTextStyle: WidgetStatePropertyAll(
      TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide.none,
    ),
  ),
);

const softShadow = [
  BoxShadow(color: Color(0x16000000), blurRadius: 18, offset: Offset(0, 7)),
];
