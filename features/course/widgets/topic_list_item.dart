import 'package:flutter/material.dart';
import 'package:notesmedia/features/course/models/topic_model.dart';
import 'package:notesmedia/features/course/providers/course_topics_provider.dart';
import 'package:notesmedia/features/course/screens/topic_details_screen.dart';
import 'package:provider/provider.dart';

class TopicListItem extends StatelessWidget {
  final Topic topic;
  final int courseId;

  const TopicListItem({
    super.key,
    required this.topic,
    required this.courseId,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final provider = Provider.of<CourseTopicsProvider>(context, listen: false);

    final topicName = topic.topic;
    final topicDescription =
    (topic.descriptionSeo?.trim().isNotEmpty ?? false)
        ? topic.descriptionSeo
        : 'Explore this topic to enhance your knowledge!';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TopicDetailsScreen(
              courseId: courseId,
              topicNameId: topic.topicNameId,
              topicName: topicName,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: theme.dividerColor.withOpacity(0.3),
          ),
          boxShadow: isDark
              ? []
              : [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              spreadRadius: 1,
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(2.5),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF6366F1).withOpacity(0.7),
                        const Color(0xFF4F46E5).withOpacity(0.7),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: theme.scaffoldBackgroundColor,
                    child: const Icon(
                      Icons.menu_book_rounded,
                      size: 26,
                      color: Color(0xFF4F46E5),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    topicName,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    topicDescription!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color:
                      theme.textTheme.bodyMedium?.color?.withOpacity(0.8),
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: Icon(
                    Icons.download_rounded,
                    size: 24,
                    color: isDark ? Colors.teal[300] : const Color(0xFF1E40AF),
                  ),
                  onPressed: () async {
                    final message = await provider.saveToCache(
                        courseId, topicName, topic.topicNameId);
                    if (context.mounted && message != null) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text(message)));
                    }
                  },
                  tooltip: 'Save Offline',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
