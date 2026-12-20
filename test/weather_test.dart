import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/core/utils/weather_condition.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('conditionFor', () {
    test('maps clear sky by day and night', () {
      expect(conditionFor(0).label, 'Clear sky');
      expect(conditionFor(0, isDay: false).label, 'Clear night');
    });

    test('maps rain and thunderstorm codes', () {
      expect(conditionFor(63).label, 'Rain');
      expect(conditionFor(95).label, 'Thunderstorm');
    });
  });

  group('WeatherData.fromJson', () {
    final json = <String, dynamic>{
      'current': {
        'time': '2026-12-15T14:15',
        'temperature_2m': 24.4,
        'apparent_temperature': 23.0,
        'relative_humidity_2m': 40,
        'wind_speed_10m': 12.5,
        'surface_pressure': 1012.3,
        'weather_code': 1,
        'is_day': 1,
      },
      'hourly': {
        'time': ['2026-12-15T13:00', '2026-12-15T14:00', '2026-12-15T15:00'],
        'temperature_2m': [23.0, 24.0, 25.0],
        'weather_code': [0, 1, 2],
      },
      'daily': {
        'time': ['2026-12-15'],
        'weather_code': [1],
        'temperature_2m_max': [26.0],
        'temperature_2m_min': [15.0],
        'precipitation_probability_max': [null],
        'sunrise': ['2026-12-15T06:30'],
        'sunset': ['2026-12-15T16:50'],
        'uv_index_max': [4.5],
      },
    };

    test('parses current, hourly (from current hour) and daily data', () {
      final data = WeatherData.fromJson(json);

      expect(data.current.temperature, 24.4);
      expect(data.current.isDay, isTrue);
      expect(data.hourly.first.time.hour, 14);
      expect(data.hourly.length, 2);
      expect(data.daily.single.rainChance, 0);
      expect(data.daily.single.maxTemp, 26.0);
    });
  });
}
