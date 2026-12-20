import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_app/core/router/app_router.dart';
import 'package:weather_app/providers/city_providers.dart';
import 'package:weather_app/widgets/empty_view.dart';
import 'package:weather_app/widgets/favorite_city_card.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Favorite cities')),
      body: favorites.isEmpty
          ? const EmptyView(
              icon: Icons.favorite_border_rounded,
              message: 'No favorites yet.\nTap the heart on any city to save it.',
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favorites.length,
              itemBuilder: (_, index) {
                final city = favorites[index];
                return FavoriteCityCard(
                  city: city,
                  onTap: () {
                    ref.read(selectedCityProvider.notifier).select(city);
                    context.go(AppRoutes.home);
                  },
                );
              },
            ),
    );
  }
}
