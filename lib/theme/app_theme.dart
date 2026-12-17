import 'package:flutter/material.dart';

/// Colors of the app.
class AppColors {
  static const Color primary = Color(0xFF00843D);
}

ThemeData buildTheme() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
  );
}
