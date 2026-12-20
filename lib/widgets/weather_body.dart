import 'package:flutter/material.dart';
import 'package:weather_app/core/theme/app_theme.dart';
import 'package:weather_app/core/utils/formatters.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/widgets/current_weather_card.dart';
import 'package:weather_app/widgets/daily_forecast_card.dart';
import 'package:weather_app/widgets/details_grid.dart';
import 'package:weather_app/widgets/fade_slide_in.dart';
import 'package:weather_app/widgets/hourly_forecast_list.dart';

class WeatherBody extends StatelessWidget {
  const WeatherBody({
    super.key,
    required this.city,
    required this.data,
    required this.unit,
    required this.userName,
    required this.onRefresh,
    required this.onDayTap,
  });

  final City city;
  final WeatherData data;
  final String unit;
  final String userName;
  final Future<void> Function() onRefresh;
  final ValueChanged<DailyForecast> onDayTap;

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 18) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final current = data.current;

    return RefreshIndicator(
      onRefresh: onRefresh,
      color: Theme.of(context).colorScheme.onPrimary,
      backgroundColor: AppColors.onImage,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          Text(
            '$_greeting, $userName',
            style: textTheme.titleMedium
                ?.copyWith(color: AppColors.onImageMuted),
          ),
          const SizedBox(height: 16),
          FadeSlideIn(
            child: CurrentWeatherCard(
              city: city,
              current: current,
              today: data.daily.first,
            ),
          ),
          const SizedBox(height: 28),
          FadeSlideIn(
            order: 1,
            child: HourlyForecastList(hours: data.hourly),
          ),
          const SizedBox(height: 12),
          FadeSlideIn(
            order: 2,
            child: DailyForecastCard(days: data.daily, onDayTap: onDayTap),
          ),
          const SizedBox(height: 12),
          FadeSlideIn(
            order: 3,
            child: DetailsGrid(
              items: [
                DetailItem(
                  icon: Icons.thermostat_rounded,
                  label: 'Feels like',
                  value: '${current.feelsLike.round()}$unit',
                ),
                DetailItem(
                  icon: Icons.water_drop_rounded,
                  label: 'Humidity',
                  value: '${current.humidity}%',
                ),
                DetailItem(
                  icon: Icons.air_rounded,
                  label: 'Wind',
                  value: '${current.windSpeed.round()} km/h',
                ),
                DetailItem(
                  icon: Icons.speed_rounded,
                  label: 'Pressure',
                  value: '${current.pressure.round()} hPa',
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              'Updated ${Formatters.time(current.time)}',
              style: textTheme.labelMedium
                  ?.copyWith(color: AppColors.onImageMuted),
            ),
          ),
        ],
      ),
    );
  }
}
