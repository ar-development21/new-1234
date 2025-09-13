import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/ai/models/chat_message.dart';
import 'package:notesmedia/features/ai/screens/ai_chat_bottom_sheet.dart';
import 'package:notesmedia/features/course/models/topic_model.dart';
import 'package:notesmedia/features/course/services/course_service.dart';
import 'package:notesmedia/features/course/widgets/topic_details_content.dart';
import 'package:notesmedia/features/course/widgets/topic_details_header.dart';

class TopicDetailsScreen extends StatefulWidget {
  final int courseId;
  final String topicNameId;
  final String topicName;

  const TopicDetailsScreen({
    super.key,
    required this.courseId,
    required this.topicNameId,
    required this.topicName,
  });

  @override
  State<TopicDetailsScreen> createState() => _TopicDetailsScreenState();
}

class _TopicDetailsScreenState extends State<TopicDetailsScreen> {
  late Future<TopicDetails> _topicDetailsFuture;
  final CourseService _apiService = CourseService();
  bool _isFullScreen = false;

  final List<ChatMessage> _chatHistory = [];
  bool _isAiThinking = false;

  @override
  void initState() {
    super.initState();
    _fetchTopicDetails();

    if (_chatHistory.isEmpty) {
      _chatHistory.add(const ChatMessage.ai(
        message: "Hello! How can I help you understand this topic better?",
      ));
    }
  }

  @override
  void dispose() {
    if (_isFullScreen) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
    super.dispose();
  }

  void _fetchTopicDetails() {
    setState(() {
      _topicDetailsFuture = _apiService.fetchTopicDetails(
        courseId: widget.courseId,
        topicNameId: widget.topicNameId,
      );
    });
  }

  Future<void> _handleAiQuery(String query, String context) async {
    if (query.isEmpty || _isAiThinking) return;

    setState(() {
      _chatHistory.add(ChatMessage.user(message: query));
      _isAiThinking = true;
    });

    try {
      final response =
      await _apiService.getAiInsight(prompt: query, context: context);
      if (mounted) {
        setState(() {
          _chatHistory.add(ChatMessage.ai(message: response));
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _chatHistory.add(const ChatMessage.ai(
            message: "Sorry, I couldn't process that. Please try again.",
          ));
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isAiThinking = false;
        });
      }
    }
  }

  void _showAiChat(String topicContent) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return SizedBox(
              height: MediaQuery.of(context).size.height * 0.8,
              child: AiChatBottomSheet(
                messages: _chatHistory
                    .map((e) => e.map(
                    user: (u) =>
                    {'text': u.message, 'isUser': true},
                    ai: (a) =>
                    {'text': a.message, 'isUser': false}))
                    .toList(), // This mapping needs adjustment based on AiChatBottomSheet
                isThinking: _isAiThinking,
                onSendMessage: (query) async {
                  await _handleAiQuery(query, topicContent);
                  if (mounted) {
                    setModalState(() {});
                  }
                },
              ),
            );
          },
        );
      },
    );
  }

  void _toggleFullScreen() {
    setState(() => _isFullScreen = !_isFullScreen);
    if (_isFullScreen) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    }
  }

  @override
  Widget build(BuildContext context) {
    final title =
    widget.topicName.isNotEmpty ? widget.topicName : 'Topic Details';

    return Scaffold(
      body: FutureBuilder<TopicDetails>(
        future: _topicDetailsFuture,
        builder: (context, snapshot) {
          final String topicContent = snapshot.hasData
              ? (snapshot.data!.currentTopic.textData ?? 'No content available.')
              : '';

          return Stack(
            children: [
              Column(
                children: [
                  if (!_isFullScreen) TopicDetailsHeader(title: title),
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async => _fetchTopicDetails(),
                      child: _buildBody(snapshot),
                    ),
                  ),
                ],
              ),
              if (snapshot.connectionState == ConnectionState.done &&
                  !snapshot.hasError &&
                  snapshot.data != null &&
                  !_isFullScreen)
                Positioned(
                  bottom: 24,
                  right: 24,
                  child: FloatingActionButton(
                    backgroundColor: const Color(0xFF6366F1),
                    elevation: 6,
                    shape: const CircleBorder(),
                    onPressed: () => _showAiChat(topicContent),
                    tooltip: 'Ask AI',
                    child: const Icon(Icons.auto_awesome,
                        color: Colors.white, size: 22),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildBody(AsyncSnapshot<TopicDetails> snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(child: CircularProgressIndicator());
    }
    if (snapshot.hasError) {
      return _ErrorState(
        message: snapshot.error.toString(),
        onRetry: _fetchTopicDetails,
      );
    }
    if (!snapshot.hasData) {
      return const _EmptyState();
    }

    return TopicDetailsContent(
      topicDetails: snapshot.data!,
      isFullScreen: _isFullScreen,
      onToggleFullScreen: _toggleFullScreen,
      courseId: widget.courseId,
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) =>
      Center(child: Text('No content available.', style: GoogleFonts.poppins()));
}

class _ErrorState extends StatelessWidget {
  const _ErrorState({required this.message, required this.onRetry});
  final String message;
  final VoidCallback onRetry;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                    color: Theme.of(context).colorScheme.error)),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
              onPressed: onRetry,
              style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.error,
                  foregroundColor: Theme.of(context).colorScheme.onError),
            )
          ],
        ),
      ),
    );
  }
}
