import 'package:flutter/material.dart';
import 'package:weather_app/core/theme/app_theme.dart';
import 'package:weather_app/core/utils/formatters.dart';
import 'package:weather_app/core/utils/weather_condition.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/models/weather.dart';

class CurrentWeatherCard extends StatelessWidget {
  const CurrentWeatherCard({
    super.key,
    required this.city,
    required this.current,
    required this.today,
  });

  final City city;
  final CurrentWeather current;
  final DailyForecast today;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final condition = conditionFor(current.code, isDay: current.isDay);

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on_rounded, size: 20),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                city.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleLarge,
              ),
            ),
          ],
        ),
        Text(
          city.subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.bodyMedium?.copyWith(color: AppColors.onImageMuted),
        ),
        const SizedBox(height: 24),
        Icon(
          condition.icon,
          size: 104,
          shadows: const [Shadow(blurRadius: 28, color: AppColors.iconGlow)],
        ),
        Text('${current.temperature.round()}°', style: textTheme.displayLarge),
        Text(condition.label, style: textTheme.titleLarge),
        const SizedBox(height: 16),
        DecoratedBox(
          decoration: BoxDecoration(
            color: AppColors.glass,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.glassBorder),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(
              'H ${Formatters.temp(today.maxTemp)}    '
              'L ${Formatters.temp(today.minTemp)}',
              style: textTheme.titleMedium,
            ),
          ),
        ),
      ],
    );
  }
}
