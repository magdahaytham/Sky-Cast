import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/models/temp_unit.dart';
import 'package:weather_app/providers/storage_providers.dart';

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ref.read(storageServiceProvider).themeMode;

  void setMode(ThemeMode mode) {
    state = mode;
    ref.read(storageServiceProvider).saveThemeMode(mode);
  }
}

class UnitNotifier extends Notifier<TempUnit> {
  @override
  TempUnit build() => ref.read(storageServiceProvider).unit;

  void setUnit(TempUnit unit) {
    state = unit;
    ref.read(storageServiceProvider).saveUnit(unit);
  }
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

final unitProvider =
    NotifierProvider<UnitNotifier, TempUnit>(UnitNotifier.new);
