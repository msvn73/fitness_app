import 'package:flutter/material.dart';

/// Uygulama genelinde kullanılacak renk paleti
class AppColors {
  // Ana renkler - Modern fitness app teması
  static const Color primary = Color(0xFF667EEA); // Soft purple-blue
  static const Color primaryLight = Color(0xFF9F7AEA);
  static const Color primaryDark = Color(0xFF553C9A);

  static const Color secondary = Color(0xFF764BA2); // Purple
  static const Color secondaryLight = Color(0xFF9F7AEA);
  static const Color secondaryDark = Color(0xFF553C9A);

  static const Color accent = Color(0xFF00D4AA); // Mint green
  static const Color accentLight = Color(0xFF4FD1C7);
  static const Color accentDark = Color(0xFF059669);

  // Nötr renkler
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color grey50 = Color(0xFFF9FAFB);
  static const Color grey100 = Color(0xFFF3F4F6);
  static const Color grey200 = Color(0xFFE5E7EB);
  static const Color grey300 = Color(0xFFD1D5DB);
  static const Color grey400 = Color(0xFF9CA3AF);
  static const Color grey500 = Color(0xFF6B7280);
  static const Color grey600 = Color(0xFF4B5563);
  static const Color grey700 = Color(0xFF374151);
  static const Color grey800 = Color(0xFF1F2937);
  static const Color grey900 = Color(0xFF111827);

  // Durum renkleri
  static const Color success = Color(0xFF00D4AA);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFFF5A5F);
  static const Color info = Color(0xFF6B73FF);

  // Gradient renkler - Modern fitness teması
  static const List<Color> primaryGradient = [
    Color(0xFF667EEA),
    Color(0xFF764BA2),
  ];
  static const List<Color> secondaryGradient = [
    Color(0xFF764BA2),
    Color(0xFFF093FB),
  ];
  static const List<Color> accentGradient = [
    Color(0xFF00D4AA),
    Color(0xFF4FD1C7),
  ];
  static const List<Color> sunsetGradient = [
    Color(0xFFFF5A5F),
    Color(0xFFFF9472),
  ];
  static const List<Color> oceanGradient = [
    Color(0xFF667EEA),
    Color(0xFF00D4AA),
  ];
  static const List<Color> warmGradient = [
    Color(0xFFFF5A5F),
    Color(0xFFF093FB),
  ];

  // Card ve surface renkleri
  static const Color cardLight = Color(0xFFFFFFFF);
  static const Color cardDark = Color(0xFF1F2937);
  static const Color surfaceLight = Color(0xFFF9FAFB);
  static const Color surfaceDark = Color(0xFF111827);

  // Metin renkleri
  static const Color textPrimaryLight = Color(0xFF111827);
  static const Color textSecondaryLight = Color(0xFF6B7280);
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xFF9CA3AF);
}
