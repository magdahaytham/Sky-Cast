import 'package:flutter/material.dart';
import 'package:weather_app/models/city.dart';

class CityTile extends StatelessWidget {
  const CityTile({
    super.key,
    required this.city,
    required this.onTap,
    this.trailing,
  });

  final City city;
  final VoidCallback onTap;
  final Widget? trailing; // icon displayed at the end of the ListTile, such as a favorite icon or a delete button.

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: scheme.primaryContainer,
          child: Icon(Icons.location_on_rounded, color: scheme.onPrimaryContainer),
        ),
        title: Text(city.name),
        subtitle: Text(city.subtitle),
        trailing: trailing,
      ),
    );
  }
}
