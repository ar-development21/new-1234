import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FaqTile extends StatelessWidget {
  const FaqTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ExpansionTile(
      leading: Icon(Icons.quiz_outlined,
          color: Theme.of(context).colorScheme.primary),
      title: Text("FAQ", style: GoogleFonts.poppins()),
      tilePadding: EdgeInsets.zero,
      children: <Widget>[
        ListTile(
          title: Text("How to download notes?",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          subtitle: Text(
              "On any topic page, tap the download icon to save the notes for offline access in your library.",
              style: GoogleFonts.poppins()),
        ),
        ListTile(
          title: Text("How to change my course?",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
          subtitle: Text(
              "You can change your preferred course (B.C.A or B.Tech) from the 'Edit Profile' section.",
              style: GoogleFonts.poppins()),
        ),
      ],
    );
  }
}
