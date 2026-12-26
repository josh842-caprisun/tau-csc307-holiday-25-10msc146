import 'package:flutter/material.dart';

class NordicColors {
  static const Color bg = Color(0xFFF6F5FA);
  static const Color card = Color(0xFFFFFFFF);
  static const Color tint = Color(0xFFECE8F6);
  static const Color border = Color(0xFFDDD7EC);
  static const Color ink = Color(0xFF1C1629);
  static const Color muted = Color(0xFF5F5672);
  static const Color aubergine = Color(0xFF221836);
  static const Color aubergineText = Color(0xFFF4F1FA);
  static const Color plum = Color(0xFF5E35B1);
  static const Color mint = Color(0xFF157F64);
  static const Color mintSoft = Color(0xFFE4F6F0);
  static const Color crimson = Color(0xFFC4364B);
  static const Color crimsonSoft = Color(0xFFFCE9EC);
  static const Color amber = Color(0xFFD07A18);
  static const Color sky = Color(0xFF2B6CB0);
}

class NordicTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: NordicColors.plum,
      primary: NordicColors.plum,
      onPrimary: Colors.white,
      secondary: NordicColors.mint,
      onSecondary: Colors.white,
      surface: NordicColors.card,
      onSurface: NordicColors.ink,
      outline: NordicColors.border,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: NordicColors.bg,
      fontFamily: 'Sora',
      appBarTheme: const AppBarTheme(
        backgroundColor: NordicColors.bg,
        foregroundColor: NordicColors.ink,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: NordicColors.card,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: NordicColors.border),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: NordicColors.card,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: NordicColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: NordicColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: NordicColors.plum, width: 1.6),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: NordicColors.aubergine,
        contentTextStyle: const TextStyle(
          fontFamily: 'Sora',
          color: NordicColors.aubergineText,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
