import 'package:flutter/material.dart';

class WeatherCondition {
  const WeatherCondition(this.label, this.icon);

  final String label;
  final IconData icon;
}

/// Maps a WMO weather code (used by Open-Meteo) to a label and an icon.
WeatherCondition conditionFor(int code, {bool isDay = true}) {
  if (code == 0) {
    return isDay
        ? const WeatherCondition('Clear sky', Icons.wb_sunny_rounded)
        : const WeatherCondition('Clear night', Icons.nightlight_round);
  }
  if (code <= 2) {
    return isDay
        ? const WeatherCondition('Partly cloudy', Icons.wb_cloudy_rounded)
        : const WeatherCondition('Partly cloudy', Icons.nights_stay_rounded);
  }
  if (code == 3) {
    return const WeatherCondition('Overcast', Icons.cloud_rounded);
  }
  if (code == 45 || code == 48) {
    return const WeatherCondition('Foggy', Icons.cloud_queue_rounded);
  }
  if (code >= 51 && code <= 57) {
    return const WeatherCondition('Drizzle', Icons.grain_rounded);
  }
  if ((code >= 61 && code <= 67) || (code >= 80 && code <= 82)) {
    return const WeatherCondition('Rain', Icons.umbrella_rounded);
  }
  if ((code >= 71 && code <= 77) || code == 85 || code == 86) {
    return const WeatherCondition('Snow', Icons.ac_unit_rounded);
  }
  if (code >= 95) {
    return const WeatherCondition('Thunderstorm', Icons.thunderstorm_rounded);
  }
  return const WeatherCondition('Unknown', Icons.help_outline_rounded);
}
