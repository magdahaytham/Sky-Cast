import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/models/city.dart';
import 'package:weather_app/providers/storage_providers.dart';

class SelectedCityNotifier extends Notifier<City> {
  @override
  City build() => ref.read(storageServiceProvider).lastCity ?? City.cairo;

  void select(City city) {
    state = city;
    ref.read(storageServiceProvider).saveLastCity(city);
  }
}

class FavoritesNotifier extends Notifier<List<City>> {
  @override
  List<City> build() => ref.read(storageServiceProvider).favorites;

  void toggle(City city) {
    state = state.contains(city)
        ? state.where((item) => item != city).toList()
        : [...state, city];
    ref.read(storageServiceProvider).saveFavorites(state);
  }
  // if city is in favorites, save all other cities in a list and remove the choosen city
  // if city is not in favorites, add all current favorites to the list and appent the choosen city to the list
}

final selectedCityProvider =
    NotifierProvider<SelectedCityNotifier, City>(SelectedCityNotifier.new);

final favoritesProvider =
    NotifierProvider<FavoritesNotifier, List<City>>(FavoritesNotifier.new);
