import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TopicDetailsHeader extends StatelessWidget {
  const TopicDetailsHeader({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    // This widget creates the consistent header for the topic details page.
    return Container(
      padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 5,
          bottom: 15,
          left: 5,
          right: 15),
      decoration: const BoxDecoration(
        color: Color(0xFF4F46E5),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              title,
              style: GoogleFonts.poppins(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

