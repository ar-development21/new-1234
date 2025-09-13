import 'package:flutter/material.dart';
import 'package:notesmedia/features/progress/widgets/animated_placeholder_icon.dart';
import 'package:notesmedia/features/progress/widgets/coming_soon_text.dart';
import 'package:notesmedia/features/progress/widgets/progress_shimmer.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: const SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedPlaceholderIcon(),
              SizedBox(height: 32),
              ComingSoonText(),
              SizedBox(height: 32),
              ProgressShimmer(),
            ],
          ),
        ),
      ),
    );
  }
}
