import 'package:flutter/material.dart';
import 'package:weather_app/core/theme/app_theme.dart';

/// Animated gradient that also switches the subtree to white-on-gradient colors.
class WeatherBackground extends StatelessWidget {
  const WeatherBackground({
    super.key,
    required this.colors,
    required this.child,
    this.borderRadius,
  });

  final List<Color> colors;
  final Widget child;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final base = Theme.of(context);
    final scheme = base.colorScheme.copyWith(
      primary: AppColors.onImage,
      onPrimary: colors.first,
      onSurface: AppColors.onImage,
      onSurfaceVariant: AppColors.onImageMuted,
      outline: AppColors.onImageMuted,
      error: AppColors.errorOnImage,
    );
    return AnimatedContainer(
      duration: const Duration(milliseconds: 700),
      clipBehavior: Clip.antiAlias, //دي بتخلي المحتوى اللي جوه الحاوية يلتزم بحدودها المستديرة بشكل ناعم.
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colors,
        ),
      ),
      child: Theme(
        data: base.copyWith(
          colorScheme: scheme,
          textTheme: base.textTheme.apply(
            bodyColor: AppColors.onImage,
            displayColor: AppColors.onImage,
          ),
          iconTheme: base.iconTheme.copyWith(color: AppColors.onImage),
        ),
        child: child,
      ),
    );
  }
}
