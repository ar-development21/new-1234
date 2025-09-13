import 'package:flutter/material.dart';

class SlidingGradientTransform extends GradientTransform {
  const SlidingGradientTransform({required this.percent});

  final double percent;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(
        bounds.width * percent * 2 - bounds.width, 0.0, 0.0);
  }
}
