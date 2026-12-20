import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/core/theme/app_theme.dart';
import 'package:weather_app/core/utils/formatters.dart';
import 'package:weather_app/core/utils/weather_condition.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/providers/weather_providers.dart';
import 'package:weather_app/widgets/favorite_button.dart';
import 'package:weather_app/widgets/weather_background.dart';

class FavoriteCityCard extends ConsumerWidget {
  const FavoriteCityCard({super.key, required this.city, required this.onTap});

  final City city;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final textTheme = Theme.of(context).textTheme;
    final data = ref.watch(weatherProvider(city)).valueOrNull;
    final condition = data == null
        ? null
        : conditionFor(data.current.code, isDay: data.current.isDay);
    final colors = data == null
        ? AppGradients.neutral
        : AppGradients.forCondition(
            data.current.code,
            isDay: data.current.isDay,
          );

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: WeatherBackground(
        colors: colors,
        borderRadius: BorderRadius.circular(24),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 8, 16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          city.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleLarge
                              ?.copyWith(color: AppColors.onImage),
                        ),
                        Text(
                          city.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodyMedium
                              ?.copyWith(color: AppColors.onImageMuted),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          condition?.label ?? 'Loading...',
                          style: textTheme.titleMedium
                              ?.copyWith(color: AppColors.onImage),
                        ),
                      ],
                    ),
                  ),
                  Icon(condition?.icon ?? Icons.cloud_queue_rounded, size: 36),
                  const SizedBox(width: 8),
                  Text(
                    data == null
                        ? '--°'
                        : Formatters.temp(data.current.temperature),
                    style: textTheme.headlineSmall?.copyWith(color: AppColors.onImage),
                  ),
                  FavoriteButton(city: city),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
