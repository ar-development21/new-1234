import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:notesmedia/features/course/models/topic_model.dart';
import 'package:notesmedia/features/course/services/course_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CourseTopicsProvider extends ChangeNotifier {
  final CourseService _courseService = CourseService();
  List<Topic> _topics = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Topic> get topics => _topics;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchTopics(int courseId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _topics = await _courseService.fetchTopics(courseId);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> saveToCache(
      int courseId, String topicName, String topicNameId) async {
    try {
      final details = await _courseService.fetchTopicDetails(
          courseId: courseId, topicNameId: topicNameId);
      final topicContent = details.currentTopic.textData?.trim() ?? '';

      if (topicContent.isEmpty) {
        return 'No content available to save for $topicName';
      }

      final prefs = await SharedPreferences.getInstance();
      final key = 'cached_topic_$topicNameId';
      final data = {
        'topicName': topicName,
        'topicNameId': topicNameId,
        'courseId': courseId,
        'htmlContent': _cleanAndStyleHtml(topicContent),
        'savedAt': DateTime.now().toIso8601String(),
      };
      await prefs.setString(key, jsonEncode(data));
      return '$topicName saved for offline access';
    } catch (e) {
      return 'Failed to save content: $e';
    }
  }

  String _cleanAndStyleHtml(String rawHtml) {
    final html = rawHtml
        .replaceAll(RegExp(r'<br\s*/?>\s*<br\s*/?>', multiLine: true), '<br>')
        .replaceAll(RegExp(r'<div>\s*</div>', multiLine: true), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();

    const tableCss = '''
      <style>
        table{border-collapse:collapse;width:100%;margin:12px 0;}
        th,td{border:1px solid #E5E7EB;padding:8px;vertical-align:top;}
        th{background:#F3F4F6;font-weight:600;}
        tr:nth-child(even){background:#FAFAFA;}
        img{max-width:100%;height:auto;}
        ul{padding-left:1.25rem;}
        ol{padding-left:1.25rem;}
        p{margin:0.4rem 0;}
        h1,h2,h3{margin:0.6rem 0 0.4rem;}
        code,pre{background:#F3F4F6;padding:2px 4px;border-radius:4px;}
      </style>
    ''';

    return '$tableCss$html';
  }
}
