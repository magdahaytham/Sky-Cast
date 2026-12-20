import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/models/temp_unit.dart';

class StorageService {
  const StorageService(this._prefs);

  final SharedPreferences _prefs;

  static const _userNameKey = 'user_name';
  static const _themeKey = 'theme_mode';
  static const _unitKey = 'temp_unit';
  static const _lastCityKey = 'last_city';
  static const _favoritesKey = 'favorite_cities';

  String? get userName => _prefs.getString(_userNameKey);

  Future<void> saveUserName(String name) => _prefs.setString(_userNameKey, name);

  Future<void> clearUserName() => _prefs.remove(_userNameKey);

  ThemeMode get themeMode {
    final index = _prefs.getInt(_themeKey);
    return index == null ? ThemeMode.system : ThemeMode.values[index];
  }

  Future<void> saveThemeMode(ThemeMode mode) =>
      _prefs.setInt(_themeKey, mode.index);

  TempUnit get unit {
    final index = _prefs.getInt(_unitKey);
    return index == null ? TempUnit.celsius : TempUnit.values[index];
  }

  Future<void> saveUnit(TempUnit unit) => _prefs.setInt(_unitKey, unit.index);

  City? get lastCity {
    final raw = _prefs.getString(_lastCityKey);
    if (raw == null) return null;
    return City.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveLastCity(City city) =>
      _prefs.setString(_lastCityKey, jsonEncode(city.toJson()));

  List<City> get favorites {
    final raw = _prefs.getStringList(_favoritesKey) ?? [];
    return raw
        .map((item) => City.fromJson(jsonDecode(item) as Map<String, dynamic>))
        .toList();
  }

  Future<void> saveFavorites(List<City> cities) => _prefs.setStringList(
        _favoritesKey,
        cities.map((city) => jsonEncode(city.toJson())).toList(),
      );
}
