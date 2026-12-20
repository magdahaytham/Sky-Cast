import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/core/theme/app_theme.dart';
import 'package:weather_app/models/temp_unit.dart';
import 'package:weather_app/providers/settings_providers.dart';
import 'package:weather_app/providers/user_provider.dart';
import 'package:weather_app/widgets/weather_background.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final name = ref.watch(userNameProvider) ?? '';
    final themeMode = ref.watch(themeModeProvider);
    final unit = ref.watch(unitProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _ProfileHeader(name: name),
          const SizedBox(height: 16),
          _SettingsCard(
            icon: Icons.palette_outlined,
            title: 'Appearance',
            child: SegmentedButton<ThemeMode>(
              expandedInsets: EdgeInsets.zero,
              segments: const [
                ButtonSegment(value: ThemeMode.system, label: Text('System')),
                ButtonSegment(value: ThemeMode.light, label: Text('Light')),
                ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
              ],
              selected: {themeMode},
              onSelectionChanged: (selection) =>
                  ref.read(themeModeProvider.notifier).setMode(selection.first),
            ),
          ),
          const SizedBox(height: 12),
          _SettingsCard(
            icon: Icons.thermostat_rounded,
            title: 'Temperature unit',
            child: SegmentedButton<TempUnit>(
              expandedInsets: EdgeInsets.zero,
              segments: const [
                ButtonSegment(value: TempUnit.celsius, label: Text('°C')),
                ButtonSegment(value: TempUnit.fahrenheit, label: Text('°F')),
              ],
              selected: {unit},
              onSelectionChanged: (selection) =>
                  ref.read(unitProvider.notifier).setUnit(selection.first),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: const Icon(Icons.logout_rounded),
              title: const Text('Log out'),
              subtitle: const Text('Clears your name and returns to start'),
              onTap: () => ref.read(userNameProvider.notifier).clear(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return WeatherBackground(
      colors: AppGradients.neutral,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: AppColors.glass,
              child: Text(
                name.isEmpty ? '?' : name[0].toUpperCase(),
                style:
                    textTheme.headlineSmall?.copyWith(color: AppColors.onImage),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleLarge
                        ?.copyWith(color: AppColors.onImage),
                  ),
                  Text(
                    'Welcome back',
                    style: textTheme.bodyMedium
                        ?.copyWith(color: AppColors.onImageMuted),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingsCard extends StatelessWidget {
  const _SettingsCard({
    required this.icon,
    required this.title,
    required this.child,
  });

  final IconData icon;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20),
                const SizedBox(width: 8),
                Text(title, style: Theme.of(context).textTheme.titleMedium),
              ],
            ),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}
