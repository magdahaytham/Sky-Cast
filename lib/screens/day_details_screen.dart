import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/core/theme/app_theme.dart';
import 'package:weather_app/core/utils/formatters.dart';
import 'package:weather_app/core/utils/weather_condition.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/providers/settings_providers.dart';
import 'package:weather_app/widgets/daily_forecast_card.dart';
import 'package:weather_app/widgets/details_grid.dart';
import 'package:weather_app/widgets/weather_background.dart';

class DayDetailsScreen extends ConsumerWidget {
  const DayDetailsScreen({super.key, required this.day});

  final DailyForecast day;

  String get _daylight {
    final length = day.sunset.difference(day.sunrise);
    return '${length.inHours}h ${length.inMinutes % 60}m';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final unit = ref.watch(unitProvider).symbol;
    final condition = conditionFor(day.code);

    return WeatherBackground(
      colors: AppGradients.forCondition(day.code, isDay: true),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.light,
          title: Text(
            '${Formatters.weekday(day.date)}, ${Formatters.shortDate(day.date)}',
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
          children: [
            Center(
              child: Hero(
                tag: dayHeroTag(day),
                child: Icon(
                  condition.icon,
                  size: 128,
                  shadows: const [
                    Shadow(blurRadius: 28, color: AppColors.iconGlow),
                  ],
                ),
              ),
            ),
            Center(
              child: Text(
                '${day.maxTemp.round()}$unit',
                style: textTheme.displayLarge,
              ),
            ),
            Center(child: Text(condition.label, style: textTheme.titleLarge)),
            const SizedBox(height: 4),
            Center(
              child: Text(
                'Low ${day.minTemp.round()}$unit',
                style: textTheme.titleMedium
                    ?.copyWith(color: AppColors.onImageMuted),
              ),
            ),
            const SizedBox(height: 28),
            DetailsGrid(
              items: [
                DetailItem(
                  icon: Icons.umbrella_rounded,
                  label: 'Chance of rain',
                  value: '${day.rainChance}%',
                ),
                DetailItem(
                  icon: Icons.wb_sunny_outlined,
                  label: 'UV index',
                  value: day.uvIndex.toStringAsFixed(1),
                ),
                DetailItem(
                  icon: Icons.wb_twilight_rounded,
                  label: 'Sunrise',
                  value: Formatters.time(day.sunrise),
                ),
                DetailItem(
                  icon: Icons.nights_stay_outlined,
                  label: 'Sunset',
                  value: Formatters.time(day.sunset),
                ),
                DetailItem(
                  icon: Icons.timelapse_rounded,
                  label: 'Daylight',
                  value: _daylight,
                ),
                DetailItem(
                  icon: Icons.thermostat_rounded,
                  label: 'Low',
                  value: '${day.minTemp.round()}$unit',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
