import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:notesmedia/features/course/models/topic_model.dart';

class CourseService {
  final String _baseUrl = 'https://notesmedia.in/api';

  Future<List<Topic>> fetchTopics(int courseId) async {
    final response = await http.get(
      Uri.parse('$_baseUrl/get_course_topics?course_id=$courseId'),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      if (jsonData['status'] == 'success') {
        final List<dynamic> data = jsonData['data'];
        return data.map((json) => Topic.fromJson(json)).toList();
      } else {
        throw Exception(jsonData['message'] ?? 'Failed to load topics');
      }
    } else {
      throw Exception('Failed to load topics');
    }
  }

  Future<TopicDetails> fetchTopicDetails(
      {required int courseId, required String topicNameId}) async {
    final uri = Uri.parse(
        '$_baseUrl/get_topic_details?course_id=$courseId&topic_name_id=$topicNameId');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      if (jsonData['status'] == 'success' && jsonData['data'] != null) {
        return TopicDetails.fromJson(jsonData['data']);
      } else {
        throw Exception(jsonData['message'] ?? 'Failed to load topic details');
      }
    } else {
      throw Exception('Failed to load topic details');
    }
  }

  Future<String> getAiInsight(
      {required String prompt, required String context}) async {
    // Placeholder for AI insight API call
    await Future.delayed(const Duration(seconds: 2));
    return "This is an AI-powered insight for your query: '$prompt'";
  }
}
