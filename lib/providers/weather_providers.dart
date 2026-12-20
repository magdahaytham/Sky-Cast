import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/core/constants/api_constants.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/providers/settings_providers.dart';
import 'package:weather_app/services/weather_service.dart';

final dioProvider = Provider<Dio>(
  (ref) => Dio(
    BaseOptions(
      connectTimeout: ApiConstants.connectTimeout,
      receiveTimeout: ApiConstants.receiveTimeout,
    ),
  ),
);

final weatherServiceProvider = Provider<WeatherService>(
  (ref) => WeatherService(ref.watch(dioProvider)),
);

/// Forecast for one city. Refetches automatically when the unit changes.
final weatherProvider =
    FutureProvider.autoDispose.family<WeatherData, City>((ref, city) {
  final unit = ref.watch(unitProvider);
  return ref.watch(weatherServiceProvider).fetchWeather(city, unit);
});

final citySearchProvider =
    FutureProvider.autoDispose.family<List<City>, String>((ref, query) {
  return ref.watch(weatherServiceProvider).searchCities(query);
});
