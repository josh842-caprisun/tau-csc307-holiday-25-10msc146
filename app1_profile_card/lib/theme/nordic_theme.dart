import 'package:flutter/material.dart';

class NordicColors {
  static const Color lightBg = Color(0xFFF6F5FA);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightTint = Color(0xFFECE8F6);
  static const Color lightBorder = Color(0xFFDDD7EC);
  static const Color lightInk = Color(0xFF1C1629);
  static const Color lightMuted = Color(0xFF5F5672);

  static const Color darkBg = Color(0xFF100D18);
  static const Color darkCard = Color(0xFF1A1526);
  static const Color darkTint = Color(0xFF251F36);
  static const Color darkBorder = Color(0xFF342C4A);
  static const Color darkInk = Color(0xFFF4F1FA);
  static const Color darkMuted = Color(0xFFA99FC0);

  static const Color plum = Color(0xFF5E35B1);
  static const Color plumBright = Color(0xFFA382F6);
  static const Color aubergine = Color(0xFF221836);
  static const Color mint = Color(0xFF157F64);
  static const Color mintBright = Color(0xFF3FD1A5);
}

class NordicTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: NordicColors.plum,
      brightness: Brightness.light,
      primary: NordicColors.plum,
      onPrimary: Colors.white,
      secondary: NordicColors.mint,
      onSecondary: Colors.white,
      surface: NordicColors.lightCard,
      onSurface: NordicColors.lightInk,
      outline: NordicColors.lightBorder,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: NordicColors.lightBg,
      fontFamily: 'Sora',
      appBarTheme: const AppBarTheme(
        backgroundColor: NordicColors.lightBg,
        foregroundColor: NordicColors.lightInk,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: NordicColors.lightCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: NordicColors.lightBorder),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: NordicColors.aubergine,
        contentTextStyle: const TextStyle(
          fontFamily: 'Sora',
          color: NordicColors.darkInk,
          fontSize: 13,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: NordicColors.plumBright,
      brightness: Brightness.dark,
      primary: NordicColors.plumBright,
      onPrimary: NordicColors.darkBg,
      secondary: NordicColors.mintBright,
      onSecondary: NordicColors.darkBg,
      surface: NordicColors.darkCard,
      onSurface: NordicColors.darkInk,
      outline: NordicColors.darkBorder,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: NordicColors.darkBg,
      fontFamily: 'Sora',
      appBarTheme: const AppBarTheme(
        backgroundColor: NordicColors.darkBg,
        foregroundColor: NordicColors.darkInk,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      cardTheme: CardThemeData(
        color: NordicColors.darkCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: NordicColors.darkBorder),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: NordicColors.lightCard,
        contentTextStyle: const TextStyle(
          fontFamily: 'Sora',
          color: NordicColors.lightInk,
          fontSize: 13,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
