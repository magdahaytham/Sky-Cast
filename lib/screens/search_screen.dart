import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_app/core/errors/app_exception.dart';
import 'package:weather_app/core/router/app_router.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/providers/city_providers.dart';
import 'package:weather_app/providers/weather_providers.dart';
import 'package:weather_app/widgets/city_tile.dart';
import 'package:weather_app/widgets/empty_view.dart';
import 'package:weather_app/widgets/error_view.dart';
import 'package:weather_app/widgets/favorite_button.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  Timer? _debounce;
  String _query = '';

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(
      const Duration(milliseconds: 500),
      () => setState(() => _query = value.trim()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search city')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: _controller,
              autofocus: true,
              onChanged: _onChanged,
              decoration: InputDecoration(
                hintText: 'e.g. Alexandria, Tanta, London',
                prefixIcon: const Icon(Icons.search_rounded),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(28),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(child: _SearchResults(query: _query)),
        ],
      ),
    );
  }
}

class _SearchResults extends ConsumerWidget {
  const _SearchResults({required this.query});

  final String query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (query.length < 2) {
      return const EmptyView(
        icon: Icons.travel_explore_rounded,
        message: 'Type at least 2 letters to search for a city',
      );
    }

    return ref.watch(citySearchProvider(query)).when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => ErrorView(
            message: errorMessage(error),
            onRetry: () => ref.invalidate(citySearchProvider(query)),
          ),
          data: (cities) {
            if (cities.isEmpty) {
              return EmptyView(
                icon: Icons.search_off_rounded,
                message: 'No cities found for "$query"',
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: cities.length,
              itemBuilder: (_, index) {
                final city = cities[index];
                return CityTile(
                  city: city,
                  trailing: FavoriteButton(city: city),
                  onTap: () => _openCity(context, ref, city),
                );
              },
            );
          },
        );
  }

  void _openCity(BuildContext context, WidgetRef ref, City city) {
    ref.read(selectedCityProvider.notifier).select(city);
    context.go(AppRoutes.home);
  }
}
