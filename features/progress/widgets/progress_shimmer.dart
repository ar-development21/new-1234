import 'package:flutter/material.dart';

class ProgressShimmer extends StatelessWidget {
  const ProgressShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: LinearProgressIndicator(
        minHeight: 6,
        backgroundColor: Colors.grey[300],
        valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF4F46E5)),
      ),
    );
  }
}
