import 'package:flutter/material.dart';

class FadeSlideIn extends StatelessWidget {
  const FadeSlideIn({super.key, required this.child, this.order = 0});

  final Widget child;
  final int order;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 450 + order * 150),
      curve: Curves.easeOutCubic, //controls the speed of the animation, easeOutCubic starts fast and slows down towards the end
      builder: (_, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 24 * (1 - value)), //offset(x,y) y is the vertical axis, 24 is the distance to move, (1-value) makes it start at 24 and end at 0
          child: child,
        ),
      ),
      child: child,
    );
  }
}
