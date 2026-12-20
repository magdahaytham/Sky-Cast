import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/providers/city_providers.dart';

class FavoriteButton extends ConsumerWidget {
  const FavoriteButton({super.key, required this.city});

  final City city;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isFavorite = ref.watch(favoritesProvider).contains(city);
    return IconButton(
      tooltip: isFavorite ? 'Remove from favorites' : 'Add to favorites',
      color: isFavorite ? Theme.of(context).colorScheme.error : null,
      icon: Icon(
        isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
      ),
      onPressed: () => ref.read(favoritesProvider.notifier).toggle(city),
    );
  }
}
