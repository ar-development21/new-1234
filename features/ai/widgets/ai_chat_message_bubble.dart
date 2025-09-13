import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/ai/models/chat_message.dart';

class AiChatMessageBubble extends StatelessWidget {
  const AiChatMessageBubble({super.key, required this.message});
  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    // This widget displays a single chat message bubble, styled differently
    // for the user and the AI.
    final isUser = message is UserChatMessage;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isUser ? const Color(0xFF4F46E5) : Colors.grey[200],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(
          message.message,
          style: GoogleFonts.poppins(
            color: isUser ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }
}
