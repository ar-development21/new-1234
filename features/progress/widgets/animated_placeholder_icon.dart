import 'package:flutter/material.dart';

class AnimatedPlaceholderIcon extends StatelessWidget {
  const AnimatedPlaceholderIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.indigo[50],
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.hourglass_bottom_rounded,
        size: 64,
        color: Colors.indigo[400],
      ),
    );
  }
}
