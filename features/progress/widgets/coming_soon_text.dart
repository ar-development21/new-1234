import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ComingSoonText extends StatelessWidget {
  const ComingSoonText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "This Feature is Coming Soon",
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.grey[800],
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "We’re working hard to bring this feature to life.\nStay tuned for updates!",
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.grey[600],
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
