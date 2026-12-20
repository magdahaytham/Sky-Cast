import 'package:flutter/material.dart';
import 'package:weather_app/widgets/glass_card.dart';

class WeatherSkeleton extends StatefulWidget {
  const WeatherSkeleton({super.key});

  @override
  State<WeatherSkeleton> createState() => _WeatherSkeletonState();
}

class _WeatherSkeletonState extends State<WeatherSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1000),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: Tween<double>(begin: 0.4, end: 1).animate(_controller),
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        children: const [
          SizedBox(height: 24),
          Center(child: _Block(width: 140, height: 24)),
          SizedBox(height: 24),
          Center(child: _Block(width: 104, height: 104)),
          SizedBox(height: 16),
          Center(child: _Block(width: 170, height: 80)),
          SizedBox(height: 32),
          _Block(height: 130),
          SizedBox(height: 12),
          _Block(height: 230),
        ],
      ),
    );
  }
}

class _Block extends StatelessWidget {
  const _Block({this.width, required this.height});

  final double? width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: const GlassCard(child: SizedBox.expand()),
    );
  }
}
