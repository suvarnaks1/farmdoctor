import 'package:flutter/material.dart';

class AppColors {
  // Primary Colors
  static const Color primaryLight = Color(0xFFFEFFDE);
  static const Color primary = Color(0xFFDDFFBC);
  static const Color secondary = Color(0xFF91C788);
  static const Color accent = Color(0xFF52734D);
  
  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color greyLight = Color(0xFFF5F5F5);
  static const Color grey = Color(0xFF9E9E9E);
  static const Color greyDark = Color(0xFF616161);
  
  // Semantic Colors
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  static const Color error = Color(0xFFF44336);
  static const Color info = Color(0xFF2196F3);
  
  // Text Colors
  static const Color textPrimary = Color(0xFF212121);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textLight = Color(0xFFFFFFFF);
  
  // Background Colors
  static const Color background = Color(0xFFFEFFDE);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBackground = Color(0xFFFFFFFF);
  
  // Border Colors
  static const Color borderLight = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFBDBDBD);
  
  // Button Colors
  static const Color buttonPrimary = Color(0xFF52734D);
  static const Color buttonSecondary = Color(0xFF91C788);
  static const Color buttonDisabled = Color(0xFFBDBDBD);
  
  // Disease Status Colors
  static const Color diseaseHealthy = Color(0xFF4CAF50);      // Green
  static const Color diseaseModerate = Color(0xFFFF9800);    // Orange
  static const Color diseaseCritical = Color(0xFFF44336);    // Red
  static const Color diseaseUnknown = Color(0xFF9E9E9E);     // Grey
  
  // Chart Colors
  static const List<Color> chartColors = [
    Color(0xFF52734D),
    Color(0xFF91C788),
    Color(0xFFDDFFBC),
    Color(0xFF4CAF50),
    Color(0xFF2196F3),
    Color(0xFFFF9800),
  ];
  
  // Gradient Colors
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFFDDFFBC),
      Color(0xFF91C788),
    ],
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF91C788),
      Color(0xFF52734D),
    ],
  );
  
  // Shadow Colors
  static const BoxShadow cardShadow = BoxShadow(
    color: Color(0x0A000000),
    blurRadius: 10,
    offset: Offset(0, 4),
  );
  
  static const BoxShadow buttonShadow = BoxShadow(
    color: Color(0x1A52734D),
    blurRadius: 8,
    offset: Offset(0, 2),
  );
}