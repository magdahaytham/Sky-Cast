import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/providers/storage_providers.dart';

/// Holds the user's name. `null` means onboarding is not completed yet.
class UserNameNotifier extends Notifier<String?> {
  @override
  String? build() => ref.read(storageServiceProvider).userName;

  Future<void> save(String name) async {
    await ref.read(storageServiceProvider).saveUserName(name);
    state = name;
  }

  Future<void> clear() async {
    await ref.read(storageServiceProvider).clearUserName();
    state = null;
  }
}

final userNameProvider =
    NotifierProvider<UserNameNotifier, String?>(UserNameNotifier.new);
