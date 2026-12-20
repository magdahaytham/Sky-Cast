class CurrentWeather {
  const CurrentWeather({
    required this.time,
    required this.temperature,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.pressure,
    required this.code,
    required this.isDay,
  });

  factory CurrentWeather.fromJson(Map<String, dynamic> json) => CurrentWeather(
        time: DateTime.parse(json['time'] as String),
        temperature: (json['temperature_2m'] as num).toDouble(),
        feelsLike: (json['apparent_temperature'] as num).toDouble(),
        humidity: (json['relative_humidity_2m'] as num).toInt(),
        windSpeed: (json['wind_speed_10m'] as num).toDouble(),
        pressure: (json['surface_pressure'] as num).toDouble(),
        code: (json['weather_code'] as num).toInt(),
        isDay: json['is_day'] == 1,
      );

  final DateTime time;
  final double temperature;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final double pressure;
  final int code;
  final bool isDay;
}

class HourlyForecast {
  const HourlyForecast({
    required this.time,
    required this.temperature,
    required this.code,
  });

  final DateTime time;
  final double temperature;
  final int code;

  bool get isDay => time.hour >= 6 && time.hour < 18;    // Assuming day is from 6 AM to 6 PM
}

class DailyForecast {
  const DailyForecast({
    required this.date,
    required this.code,
    required this.maxTemp,
    required this.minTemp,
    required this.rainChance,
    required this.sunrise,
    required this.sunset,
    required this.uvIndex,
  });

  final DateTime date;
  final int code;
  final double maxTemp;
  final double minTemp;
  final int rainChance;
  final DateTime sunrise;
  final DateTime sunset;
  final double uvIndex;
}

class WeatherData {
  const WeatherData({
    required this.current,
    required this.hourly,
    required this.daily,
  });

  factory WeatherData.fromJson(Map<String, dynamic> json) {
    final current = CurrentWeather.fromJson(
      json['current'] as Map<String, dynamic>,
    );
    return WeatherData(
      current: current,
      hourly: _parseHourly(json['hourly'] as Map<String, dynamic>, current.time),
      daily: _parseDaily(json['daily'] as Map<String, dynamic>),
    );
  }

  final CurrentWeather current;
  final List<HourlyForecast> hourly;
  final List<DailyForecast> daily;
}

List<HourlyForecast> _parseHourly(Map<String, dynamic> json, DateTime now) {
  final times = (json['time'] as List).cast<String>();
  final temps = json['temperature_2m'] as List;
  final codes = json['weather_code'] as List;

  final currentHour = DateTime(now.year, now.month, now.day, now.hour);
  
  final found = times.indexWhere(
    (value) => !DateTime.parse(value).isBefore(currentHour),
  );
  // nooooooooteeeeeeeeeee
  // changing the ----times---- from string to DateTime and comparing it with the current hour to find the index of the first hour that is not before the current hour
  // DateTime(2026, 1, 1, 12).isBefore(DateTime(2026, 1, 1, 13)) // true
  // find the index of the first hour that is not before the current hour

  final start = found < 0 ? 0 : found;
  // why less than 0 ???? 
  // because if the index is not found, it will return -1, so we set the start to 0 in that case

  final end = start + 24 > times.length ? times.length : start + 24;
  //          start = 5    times.length = 48
  //    29  =    5+24    >   48      -false-   -->  29
  
  return [
    for (var i = start; i < end; i++)
      HourlyForecast(
        time: DateTime.parse(times[i]),
        temperature: (temps[i] as num).toDouble(),
        code: (codes[i] as num).toInt(),
      ),
  ];
}

List<DailyForecast> _parseDaily(Map<String, dynamic> json) {
  final dates = (json['time'] as List).cast<String>();
  final codes = json['weather_code'] as List;
  final maxTemps = json['temperature_2m_max'] as List;
  final minTemps = json['temperature_2m_min'] as List;
  final rain = json['precipitation_probability_max'] as List;
  final sunrises = (json['sunrise'] as List).cast<String>();
  final sunsets = (json['sunset'] as List).cast<String>();
  final uv = json['uv_index_max'] as List;

  return [
    for (var i = 0; i < dates.length; i++)
      DailyForecast(
        date: DateTime.parse(dates[i]),
        code: (codes[i] as num).toInt(),
        maxTemp: (maxTemps[i] as num).toDouble(),
        minTemp: (minTemps[i] as num).toDouble(),
        rainChance: (rain[i] as num?)?.toInt() ?? 0,
        sunrise: DateTime.parse(sunrises[i]),
        sunset: DateTime.parse(sunsets[i]),
        uvIndex: (uv[i] as num?)?.toDouble() ?? 0,
      ),
  ];
}
