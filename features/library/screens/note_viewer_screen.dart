// features/library/screens/note_viewer_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:notesmedia/features/library/models/note_model.dart';
import 'package:notesmedia/features/library/providers/library_provider.dart';
import 'package:provider/provider.dart';

class NoteViewerScreen extends StatelessWidget {
  final Note note;

  const NoteViewerScreen({
    super.key,
    required this.note,
  });

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Trigger a refresh when the user navigates back.
        Provider.of<LibraryProvider>(context, listen: false).triggerRefresh();
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF6366F1),
          title: Text(
            note.title,
            style: GoogleFonts.poppins(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () {
              Provider.of<LibraryProvider>(context, listen: false)
                  .triggerRefresh();
              Navigator.pop(context);
            },
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: HtmlWidget(
            note.htmlContent,
            renderMode: RenderMode.column,
            textStyle: GoogleFonts.poppins(
              fontSize: 14,
              height: 1.5,
              color: Colors.grey[700],
            ),
            enableCaching: true,
            onErrorBuilder: (context, element, error) => Text(
              'Error rendering content: $error',
              style:
              GoogleFonts.poppins(fontSize: 12, color: Colors.redAccent),
            ),
          ),
        ),
      ),
    );
  }
}
