import 'package:flutter/material.dart';
import 'package:weather_app/core/theme/app_theme.dart';

class CardHeader extends StatelessWidget {
  const CardHeader({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.onImageMuted),
        const SizedBox(width: 6),
        Text(
          label,
          style: Theme.of(context)
              .textTheme
              .labelMedium
              ?.copyWith(color: AppColors.onImageMuted),
        ),
      ],
    );
  }
}
