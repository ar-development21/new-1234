import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PreferenceItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const PreferenceItem({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 22),
          const SizedBox(width: 16),
          Text(title, style: GoogleFonts.poppins(fontSize: 15)),
          const Spacer(),
          Text(value,
              style: GoogleFonts.poppins(
                  fontSize: 15,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
