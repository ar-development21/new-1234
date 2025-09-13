import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/ai/models/chat_message.dart';
import 'package:notesmedia/features/ai/widgets/ai_chat_input.dart';
import 'package:notesmedia/features/ai/widgets/ai_chat_message_bubble.dart';

class AiChatBottomSheet extends StatefulWidget {
  final List<ChatMessage> messages;
  final bool isThinking;
  final Function(String) onSendMessage;

  const AiChatBottomSheet({
    super.key,
    required this.messages,
    required this.isThinking,
    required this.onSendMessage,
  });

  @override
  State<AiChatBottomSheet> createState() => _AiChatBottomSheetState();
}

class _AiChatBottomSheetState extends State<AiChatBottomSheet> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void didUpdateWidget(covariant AiChatBottomSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.messages.length > oldWidget.messages.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _handleSend() {
    final query = _controller.text.trim();
    if (query.isNotEmpty && !widget.isThinking) {
      widget.onSendMessage(query);
      _controller.clear();
      FocusScope.of(context).unfocus();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'AI Insights',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF4F46E5),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.only(bottom: 8),
                itemCount: widget.messages.length,
                itemBuilder: (context, index) {
                  final message = widget.messages[index];
                  return AiChatMessageBubble(message: message);
                },
              ),
            ),
            if (widget.isThinking)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 8.0),
                child: Center(
                    child:
                    LinearProgressIndicator(color: Color(0xFF6366F1))),
              ),
            AiChatInput(
              controller: _controller,
              onSend: _handleSend,
              isThinking: widget.isThinking,
            ),
          ],
        ),
      ),
    );
  }
}
