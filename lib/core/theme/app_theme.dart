import 'package:flutter/material.dart';

abstract class AppTheme {
  // Shimmer loading
  static const Color shimmerBase = Color(0xFF1A1A1A);
  static const Color shimmerHighlight = Color(0xFF2A2A2A);

  // Figma: Gray/Black #0C0C0C
  static const Color scaffoldBg = Color(0xFF0C0C0C);

  // Card background — leve elevação sobre o scaffold
  static const Color cardBg = Color(0xFF161616);

  // Figma: Gray/White #FAFAFA — texto principal
  static const Color textPrimary = Color(0xFFFAFAFA);

  // Figma: Primary/Pure #0049C8 — CTAs e destaques
  static const Color primaryBlue = Color(0xFF0049C8);

  // Figma: Tag Live #C5023C
  static const Color liveBadgeBg = Color(0xFFC5023C);

  // Borda colorida dos TeamCards
  static const List<Color> teamRingColors = [
    Color(0xFF2E7D32), // verde
    Color(0xFF1565C0), // azul
    Color(0xFFF9A825), // amarelo
    Color(0xFFC5023C), // vermelho
    Color(0xFF7B1FA2), // roxo
  ];

  // Espaçamentos Figma
  static const double pagePadding = 24.0;
  static const double sectionGap = 48.0;
  static const double cardGap = 16.0;

  // Tipografia — Figma usa variáveis de font customizadas
  // Fonte ideal seria a do branding FNB; Roboto é o fallback mais próximo
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: scaffoldBg,
      primaryColor: cardBg,
      colorScheme: const ColorScheme.dark(
        primary: primaryBlue,
        surface: Color(0xFF161616),
        error: Color(0xFFFF4D6D),
      ),
      fontFamily: 'Roboto',
    );
  }
}
