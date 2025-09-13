import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AiChatInput extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSend;
  final bool isThinking;

  const AiChatInput({
    super.key,
    required this.controller,
    required this.onSend,
    required this.isThinking,
  });

  @override
  Widget build(BuildContext context) {
    // This widget provides the text input field and send button for the chat.
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: TextField(
        controller: controller,
        onSubmitted: (_) => onSend(),
        textInputAction: TextInputAction.send,
        decoration: InputDecoration(
          hintText: 'Ask a question...',
          filled: true,
          fillColor: Colors.grey[100],
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide.none,
          ),
          suffixIcon: IconButton(
            icon: const Icon(Icons.send, color: Color(0xFF4F46E5)),
            onPressed: isThinking ? null : onSend,
          ),
        ),
        style: GoogleFonts.poppins(),
      ),
    );
  }
}
