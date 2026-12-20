import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_app/core/errors/app_exception.dart';
import 'package:weather_app/core/router/app_router.dart';
import 'package:weather_app/core/theme/app_theme.dart';
import 'package:weather_app/providers/city_providers.dart';
import 'package:weather_app/providers/settings_providers.dart';
import 'package:weather_app/providers/user_provider.dart';
import 'package:weather_app/providers/weather_providers.dart';
import 'package:weather_app/widgets/error_view.dart';
import 'package:weather_app/widgets/favorite_button.dart';
import 'package:weather_app/widgets/weather_background.dart';
import 'package:weather_app/widgets/weather_body.dart';
import 'package:weather_app/widgets/weather_skeleton.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final city = ref.watch(selectedCityProvider);
    final weather = ref.watch(weatherProvider(city));
    final unit = ref.watch(unitProvider);
    final userName = ref.watch(userNameProvider) ?? '';

    final current = weather.valueOrNull?.current;
    final colors = current == null
        ? AppGradients.neutral
        : AppGradients.forCondition(current.code, isDay: current.isDay);

    return WeatherBackground(
      colors: colors,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 0,
          systemOverlayStyle: SystemUiOverlayStyle.light,
          actions: [
            FavoriteButton(city: city),
            IconButton(
              tooltip: 'Search city',
              icon: const Icon(Icons.search_rounded),
              onPressed: () => context.push(AppRoutes.search),
            ),
            IconButton(
              tooltip: 'Favorites',
              icon: const Icon(Icons.bookmarks_outlined),
              onPressed: () => context.push(AppRoutes.favorites),
            ),
            IconButton(
              tooltip: 'Settings',
              icon: const Icon(Icons.settings_outlined),
              onPressed: () => context.push(AppRoutes.settings),
            ),
          ],
        ),
        body: weather.when(
          loading: () => const WeatherSkeleton(),
          error: (error, _) => ErrorView(
            message: errorMessage(error),
            onRetry: () => ref.invalidate(weatherProvider(city)),
          ),
          data: (data) => WeatherBody(
            city: city,
            data: data,
            unit: unit.symbol,
            userName: userName,
            onRefresh: () => ref.refresh(weatherProvider(city).future),
            onDayTap: (day) => context.push(AppRoutes.day, extra: day),
          ),
        ),
      ),
    );
  }
}
