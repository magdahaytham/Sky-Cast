import 'package:dio/dio.dart';
import 'package:weather_app/core/constants/api_constants.dart';
import 'package:weather_app/core/errors/app_exception.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/models/temp_unit.dart';
import 'package:weather_app/models/weather.dart';

class WeatherService {
  const WeatherService(this._dio);

  final Dio _dio;

  Future<WeatherData> fetchWeather(City city, TempUnit unit) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiConstants.forecastUrl,
        queryParameters: {
          'latitude': city.latitude,
          'longitude': city.longitude,
          'current': 'temperature_2m,relative_humidity_2m,apparent_temperature,'
              'is_day,weather_code,surface_pressure,wind_speed_10m',
          'hourly': 'temperature_2m,weather_code',
          'daily': 'weather_code,temperature_2m_max,temperature_2m_min,'
              'precipitation_probability_max,sunrise,sunset,uv_index_max',
          'timezone': 'auto',
          'forecast_days': 7,  //توقعات لمدة 7 أيام 
          'temperature_unit': unit.apiValue,
        },
      );
      final data = response.data;
      if (data == null) throw const AppException('Empty response from server.');
      return WeatherData.fromJson(data);
    } on DioException catch (error) {
      throw AppException.fromDio(error);
    }
  }

  Future<List<City>> searchCities(String query) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        ApiConstants.geocodingUrl,
        queryParameters: {'name': query, 'count': 15, 'language': 'en'},
      );                               //اقصي عدد للنتائج 15
      final results = response.data?['results'] as List<dynamic>? ?? [];
      return results
          .map((item) => City.fromJson(item as Map<String, dynamic>))
          .toList();
    } on DioException catch (error) {
      throw AppException.fromDio(error);
    }
  }
}
