import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:weather_app/models/weather.dart';
import 'package:weather_app/providers/user_provider.dart';
import 'package:weather_app/screens/day_details_screen.dart';
import 'package:weather_app/screens/favorites_screen.dart';
import 'package:weather_app/screens/home_screen.dart';
import 'package:weather_app/screens/onboarding_screen.dart';
import 'package:weather_app/screens/search_screen.dart';
import 'package:weather_app/screens/settings_screen.dart';

abstract final class AppRoutes {
  static const onboarding = '/onboarding';
  static const home = '/';
  static const search = '/search';
  static const favorites = '/favorites';
  static const settings = '/settings';
  static const day = '/day';
}

final routerProvider = Provider<GoRouter>((ref) {
  // Re-runs `redirect` whenever the user logs in or out.
  final refresh = ValueNotifier<int>(0);
  ref.listen<String?>(userNameProvider, (_, __) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: AppRoutes.home,
    refreshListenable: refresh,
    redirect: (context, state) {
      final isOnboarded = ref.read(userNameProvider) != null;  // if the user has completed his name
      final isOnboarding = state.matchedLocation == AppRoutes.onboarding; // if the user is currently on the onboarding screen
      if (!isOnboarded && !isOnboarding) return AppRoutes.onboarding;
      if (isOnboarded && isOnboarding) return AppRoutes.home;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.home,
        builder: (_, __) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.search,
        builder: (_, __) => const SearchScreen(),
      ),
      GoRoute(
        path: AppRoutes.favorites,
        builder: (_, __) => const FavoritesScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (_, __) => const SettingsScreen(),
      ),
      GoRoute(
        path: AppRoutes.day,
        redirect: (_, state) =>
            state.extra is DailyForecast ? null : AppRoutes.home,
        builder: (_, state) =>
            DayDetailsScreen(day: state.extra! as DailyForecast),
      ),
    ],
  );
});
