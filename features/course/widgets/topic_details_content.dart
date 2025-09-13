import 'package:flutter/material.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/course/models/topic_model.dart';
import 'package:notesmedia/features/course/screens/topic_details_screen.dart';
import 'package:notesmedia/features/course/widgets/action_button.dart';
import 'package:notesmedia/features/course/widgets/nav_button.dart';
import 'package:provider/provider.dart';
import 'package:notesmedia/features/library/providers/library_provider.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class TopicDetailsContent extends StatelessWidget {
  final TopicDetails topicDetails;
  final bool isFullScreen;
  final VoidCallback onToggleFullScreen;
  final int courseId;

  const TopicDetailsContent({
    super.key,
    required this.topicDetails,
    required this.isFullScreen,
    required this.onToggleFullScreen,
    required this.courseId,
  });

  @override
  Widget build(BuildContext context) {
    final currentTopic = topicDetails.currentTopic;
    final topicContent = currentTopic.textData?.trim() ?? '';
    final topicName = currentTopic.topic;
    final previousTopics = topicDetails.previousTopics;
    final nextTopics = topicDetails.nextTopics;

    if (topicContent.isEmpty) {
      return Center(
          child:
          Text('No content available.', style: GoogleFonts.poppins()));
    }

    return GestureDetector(
      onDoubleTap: onToggleFullScreen,
      child: Stack(
        children: [
          SingleChildScrollView(
            padding: isFullScreen
                ? EdgeInsets.zero
                : const EdgeInsets.fromLTRB(16, 16, 16, 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (!isFullScreen)
                  Row(
                    children: [
                      Expanded(
                        child: ActionButton(
                          icon: Icons.download_for_offline_outlined,
                          label: 'Save Offline',
                          onTap: () =>
                              _saveToCache(context, topicContent, topicName),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ActionButton(
                          icon: Icons.check_circle_outline,
                          label: 'Mark Done',
                          onTap: () =>
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Marked as Completed')),
                              ),
                          isPrimary: false,
                        ),
                      ),
                    ],
                  ),
                if (!isFullScreen) const SizedBox(height: 20),
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  padding: isFullScreen
                      ? const EdgeInsets.symmetric(
                      vertical: 40, horizontal: 16)
                      : const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(isFullScreen ? 0 : 12),
                    border: isFullScreen
                        ? null
                        : Border.all(color: Theme.of(context).dividerColor),
                  ),
                  child: Stack(
                    children: [
                      HtmlWidget(
                        _styledHtml(topicContent, context),
                        textStyle:
                        GoogleFonts.poppins(fontSize: 15, height: 1.7),
                      ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: IconButton(
                          icon: Icon(
                            isFullScreen
                                ? Icons.fullscreen_exit
                                : Icons.fullscreen,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                          onPressed: onToggleFullScreen,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!isFullScreen) const SizedBox(height: 24),
                if (!isFullScreen)
                  Row(
                    children: [
                      if (previousTopics.isNotEmpty)
                        Expanded(
                          child: NavButton(
                            label: 'Previous',
                            icon: Icons.arrow_back,
                            onTap: () =>
                                _navigateTo(context, previousTopics.first),
                          ),
                        ),
                      if (previousTopics.isNotEmpty && nextTopics.isNotEmpty)
                        const SizedBox(width: 12),
                      if (nextTopics.isNotEmpty)
                        Expanded(
                          child: NavButton(
                            label: 'Next',
                            icon: Icons.arrow_forward,
                            primary: true,
                            onTap: () => _navigateTo(context, nextTopics.first),
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _navigateTo(BuildContext context, TopicInfo topic) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => TopicDetailsScreen(
          courseId: courseId,
          topicNameId: topic.topicNameId,
          topicName: topic.topic,
        ),
      ),
    );
  }

  Future<void> _saveToCache(
      BuildContext context, String html, String topicName) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = 'cached_topic_${topicDetails.currentTopic.topicNameId}';
      final data = {
        'topicName': topicName,
        'topicNameId': topicDetails.currentTopic.topicNameId,
        'courseId': courseId,
        'htmlContent': _styledHtml(html, context),
        'savedAt': DateTime.now().toIso8601String(),
      };
      await prefs.setString(key, jsonEncode(data));

      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('"$topicName" saved for offline access')),
      );
      Provider.of<LibraryProvider>(context, listen: false).triggerRefresh();
    } catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save content: $e')),
      );
    }
  }

  String _styledHtml(String rawHtml, BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    final textColor = isDarkMode ? '#FFFFFF' : '#1F2937';
    final tableHeaderBg = isDarkMode ? '#374151' : '#F3F4F6';
    final codeBg = isDarkMode ? '#1F2937' : '#F3F4F6';
    final borderColor = isDarkMode ? '#4B5563' : '#E5E7EB';

    final customCss = '''
      <style>
        * { 
          line-height: 1.6; 
          color: $textColor;
        }
        table { 
          border-collapse: collapse; 
          width: 100%; 
          margin: 1em 0; 
        }
        th, td { 
          border: 1px solid $borderColor; 
          padding: 10px; 
          vertical-align: top; 
        }
        th { 
          background: $tableHeaderBg; 
          font-weight: 600; 
          text-align: left; 
        }
        img { 
          max-width: 100%; 
          height: auto; 
          border-radius: 8px; 
        }
        ul, ol { 
          padding-left: 1.5em; 
        }
        p { 
          margin: 0.5em 0; 
        }
        h1, h2, h3 { 
          margin: 0.8em 0 0.4em; 
        }
        code, pre { 
          background: $codeBg; 
          padding: 8px 12px; 
          border-radius: 6px; 
          white-space: pre-wrap; 
          word-break: break-all; 
          font-family: 'Courier New', Courier, monospace; 
        }
      </style>
    ''';
    return '$customCss$rawHtml';
  }
}
