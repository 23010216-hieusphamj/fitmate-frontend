import 'package:flutter/material.dart';

abstract final class AppTheme {
  static final light = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF006B54),
      primary: const Color(0xFF005443),
      onPrimary: Colors.white,
      primaryContainer: const Color(0xFFC6F781),
      onPrimaryContainer: const Color(0xFF143418),
      surface: const Color(0xFFF6F8F5),
    ),
  );
}
