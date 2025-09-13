import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/library/models/note_model.dart';
import 'package:notesmedia/features/library/widgets/note_list_item.dart';

class NotesList extends StatelessWidget {
  final List<Note> notes;
  final bool isDownloaded;

  const NotesList({
    super.key,
    required this.notes,
    required this.isDownloaded,
  });

  @override
  Widget build(BuildContext context) {
    if (notes.isEmpty) {
      return Center(
        child: Text(
          "No ${isDownloaded ? "downloaded" : "saved"} notes yet",
          style: GoogleFonts.poppins(color: Colors.grey, fontSize: 14),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: notes.length,
      itemBuilder: (context, index) {
        final note = notes[index];
        return NoteListItem(note: note, isDownloaded: isDownloaded);
      },
    );
  }
}
