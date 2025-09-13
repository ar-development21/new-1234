import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:notesmedia/features/library/models/note_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LibraryProvider extends ChangeNotifier {
  List<Note> _downloadedNotes = [];
  List<Note> _savedNotes = [];
  bool _needsRefresh = false;

  List<Note> get downloadedNotes => _downloadedNotes;
  List<Note> get savedNotes => _savedNotes;
  bool get needsRefresh => _needsRefresh;

  LibraryProvider() {
    loadNotes();
  }

  void triggerRefresh() {
    _needsRefresh = true;
    notifyListeners();
  }

  void clearRefresh() {
    _needsRefresh = false;
  }

  Future<void> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    // Load downloaded notes
    final downloadKeys =
    prefs.getKeys().where((key) => key.startsWith('cached_topic_')).toList();
    final List<Note> tempDownloadedNotes = [];
    for (final key in downloadKeys) {
      final dataString = prefs.getString(key);
      if (dataString != null) {
        try {
          final data = jsonDecode(dataString) as Map<String, dynamic>;
          tempDownloadedNotes.add(Note(
            title: data['topicName']?.toString() ?? 'Untitled',
            subject: 'Course ID: ${data['courseId'] ?? 'Unknown'}',
            date: _formatDate(data['savedAt']?.toString() ?? ''),
            topicNameId: data['topicNameId']?.toString() ?? '',
            htmlContent: data['htmlContent']?.toString() ?? '',
            key: key,
          ));
        } catch (e) {
          continue;
        }
      }
    }

    // Load saved notes
    final savedKeys =
    prefs.getKeys().where((key) => key.startsWith('saved_topic_')).toList();
    final List<Note> tempSavedNotes = [];
    for (final key in savedKeys) {
      final dataString = prefs.getString(key);
      if (dataString != null) {
        try {
          final data = jsonDecode(dataString) as Map<String, dynamic>;
          tempSavedNotes.add(Note(
            title: data['topicName']?.toString() ?? 'Untitled',
            subject: 'Course ID: ${data['courseId'] ?? 'Unknown'}',
            date: _formatDate(data['savedAt']?.toString() ?? ''),
            topicNameId: data['topicNameId']?.toString() ?? '',
            htmlContent: data['htmlContent']?.toString() ?? '',
            key: key,
          ));
        } catch (e) {
          continue;
        }
      }
    }

    _downloadedNotes = tempDownloadedNotes;
    _savedNotes = tempSavedNotes;
    notifyListeners();
  }

  String _formatDate(String isoDate) {
    try {
      final date = DateTime.parse(isoDate);
      return "${_getMonth(date.month)} ${date.day}, ${date.year}";
    } catch (_) {
      return "Unknown Date";
    }
  }

  String _getMonth(int month) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return months[month - 1];
  }

  Future<bool> deleteNote(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final success = await prefs.remove(key);
    if (success) {
      await loadNotes();
    }
    return success;
  }
}
