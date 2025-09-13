import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/course/providers/course_topics_provider.dart';
import 'package:notesmedia/features/course/widgets/course_topics_header.dart';
import 'package:notesmedia/features/course/widgets/topic_list_item.dart';
import 'package:provider/provider.dart';

class CourseTopicsScreen extends StatefulWidget {
  final int courseId;
  final String courseName;

  const CourseTopicsScreen({
    super.key,
    required this.courseId,
    required this.courseName,
  });

  @override
  State<CourseTopicsScreen> createState() => _CourseTopicsScreenState();
}

class _CourseTopicsScreenState extends State<CourseTopicsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CourseTopicsProvider>(context, listen: false)
          .fetchTopics(widget.courseId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        children: [
          CourseTopicsHeader(courseName: widget.courseName),
          Expanded(
            child: Consumer<CourseTopicsProvider>(
              builder: (context, provider, child) {
                if (provider.isLoading) {
                  return const Center(
                      child: CircularProgressIndicator(color: Color(0xFF4F46E5)));
                }
                if (provider.errorMessage != null) {
                  return _buildErrorState(provider);
                }
                if (provider.topics.isEmpty) {
                  return _buildEmptyState();
                }
                return RefreshIndicator(
                  onRefresh: () => provider.fetchTopics(widget.courseId),
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 12),
                    itemCount: provider.topics.length,
                    itemBuilder: (context, index) {
                      final topic = provider.topics[index];
                      return TopicListItem(
                        topic: topic,
                        courseId: widget.courseId,
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(CourseTopicsProvider provider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, color: Colors.red, size: 48),
          const SizedBox(height: 10),
          Text(
            'Unable to load topics.\nPlease check your connection.',
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.red[700],
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => provider.fetchTopics(widget.courseId),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4F46E5),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              padding:
              const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
            ),
            child: Text(
              'Retry',
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.topic_outlined, size: 50, color: Colors.grey),
          const SizedBox(height: 10),
          Text(
            'No topics available for this course.',
            style: GoogleFonts.poppins(
              fontSize: 14,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
