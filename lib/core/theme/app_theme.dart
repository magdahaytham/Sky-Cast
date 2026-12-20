import 'package:flutter/material.dart';

abstract final class AppColors {
  static const seed = Color(0xFF2E7BF6);
  static const onImage = Colors.white;
  static const onImageMuted = Color(0xCCFFFFFF);
  static const glass = Color(0x29FFFFFF);
  static const glassBorder = Color(0x33FFFFFF);
  static const errorOnImage = Color(0xFFFF8A80);
  static const rain = Color(0xFF9BE7FF);
  static const rangeCool = Color(0xFF8FE3FF);
  static const rangeWarm = Color(0xFFFFC857);
  static const iconGlow = Color(0x55000000);
}

/// Background gradients that follow the weather and the time of day.
abstract final class AppGradients {
  static const _clearDay = [Color(0xFF2F80ED), Color(0xFF56CCF2)];
  static const _cloudyDay = [Color(0xFF5B7DA8), Color(0xFF9DB4CE)];
  static const _rain = [Color(0xFF3A4F6B), Color(0xFF6C849F)];
  static const _storm = [Color(0xFF2B2F4A), Color(0xFF5A5F86)];
  static const _snow = [Color(0xFF5C7C9C), Color(0xFF9DB9D3)];
  static const _fog = [Color(0xFF69727D), Color(0xFFA3ADB8)];
  static const _clearNight = [Color(0xFF0B1437), Color(0xFF2A3A7A)];
  static const _cloudyNight = [Color(0xFF1A2238), Color(0xFF3F4C6B)];

  static const neutral = _clearDay;

  static List<Color> forCondition(int code, {required bool isDay}) {
    if (code >= 95) return _storm;
    if ((code >= 71 && code <= 77) || code == 85 || code == 86) return _snow;
    if ((code >= 51 && code <= 67) || (code >= 80 && code <= 82)) return _rain;
    if (code == 45 || code == 48) return _fog;
    if (code <= 2) return isDay ? _clearDay : _clearNight;
    return isDay ? _cloudyDay : _cloudyNight;
  }
}

abstract final class AppTheme {
  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.seed,
      brightness: brightness,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      textTheme: const TextTheme(
        displayLarge: TextStyle(
          fontSize: 96,
          fontWeight: FontWeight.w200,
          letterSpacing: -2,
        ),
        headlineSmall: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
        titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        bodyMedium: TextStyle(fontSize: 14),
        labelMedium: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.8,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size.fromHeight(54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
    );
  }
}
