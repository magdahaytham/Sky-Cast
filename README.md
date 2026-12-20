# Skycast — Flutter Weather App

Skycast shows the current weather, a 24-hour outlook and a 7-day forecast for any city in the world.
Data comes from the free [Open-Meteo](https://open-meteo.com) API (no API key needed).

## Screenshots

| Onboarding | Home  | Day details | Search | Favorites | Settings (dark) |
| ---------- | ----- | ----------- | ------ | --------- | --------------- |
| _add_      | _add_ | _add_       | _add_  | _add_     | _add_           |

> Put your screenshots in `screenshots/` and link them here.

## Features

- Onboarding form with validation (name is saved locally)
- Current weather, hourly forecast, 7-day forecast
- Day details screen (rain chance, UV, sunrise, sunset)
- City search (Open-Meteo geocoding) with debounce
- Favorite cities with live temperatures
- Celsius / Fahrenheit and Light / Dark / System theme
- Pull-to-refresh, Hero animation, unit tests (bonus)

## Packages

| Package              | Why                                                     |
| -------------------- | ------------------------------------------------------- |
| `flutter_riverpod`   | State management (preferred choice)                     |
| `go_router`          | Navigation, data passing, route guard                   |
| `dio`                | HTTP client for the Open-Meteo REST API                 |
| `shared_preferences` | Local storage (name, theme, unit, last city, favorites) |

## Architecture & state flow

```
lib/
  core/        constants, errors (AppException), router, theme, utils
  models/      City, Weather models with fromJson
  services/    WeatherService (dio), StorageService (shared_preferences)
  providers/   Riverpod providers & notifiers
  screens/     one file per screen
  widgets/     small reusable widgets
```

**Flow:** `Widget (ConsumerWidget)` → `ref.watch(provider)` → `Notifier / FutureProvider` → `Service` → `Dio / SharedPreferences`.
Widgets contain no networking or storage code.

- `Provider`: `dioProvider`, `weatherServiceProvider`, `storageServiceProvider`
- `NotifierProvider`: `userNameProvider`, `selectedCityProvider`, `favoritesProvider`, `themeModeProvider`, `unitProvider`
- `FutureProvider.autoDispose.family`: `weatherProvider(city)`, `citySearchProvider(query)`
- `ref.watch` in `build`, `ref.read` inside callbacks (`onPressed`, `onTap`).
- `StatefulWidget` is used only where local UI state/resources are needed (`SearchScreen` debounce timer and `OnboardingScreen` form controller).

## Navigation (go_router)

| Route         | Screen                                                        |
| ------------- | ------------------------------------------------------------- |
| `/onboarding` | OnboardingScreen                                              |
| `/`           | HomeScreen                                                    |
| `/search`     | SearchScreen                                                  |
| `/favorites`  | FavoritesScreen                                               |
| `/settings`   | SettingsScreen                                                |
| `/day`        | DayDetailsScreen (receives a `DailyForecast` through `extra`) |

**Route guard:** the global `redirect` sends users to `/onboarding` until a name is saved, and away from it once saved.
`refreshListenable` re-evaluates the guard when the user logs in/out from Settings.

## Networking

`WeatherService` uses `dio`, catches `DioException` and converts it to an `AppException` with a clear message
(no internet, timeout, server error). Every network screen handles loading, error (with a **Try again** button) and empty states.
Pagination is not used because the forecast and city-search endpoints return small, complete result sets.

## Run

```bash
flutter create --org com.example --project-name weather_app .   # generates android/ ios/ ...
flutter pub get
flutter run
```

Delete the generated `test/widget_test.dart` if it appears (it is the default counter test).

**Important for release builds:** add this line inside `<manifest>` in
`android/app/src/main/AndroidManifest.xml`, otherwise the release APK has no internet:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

Build the APK:

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

## Tests

```bash
flutter test
```
