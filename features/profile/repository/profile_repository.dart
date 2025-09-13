import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileRepository {
  final String _baseUrl = 'https://www.google.com/search?q=https://notesmedia.in/api/user';
  final String _apiToken = 'oQtB7vmaH0W8mEuxbx3bWElxIK8jzqDfZvj7md5yXzjz12wwz18baUCgXIkR2RoG';

  Future<Map<String, dynamic>> updateUserSettings({
    required int userId,
    String? fullName,
    String? userPreference,
    String? dailyLearningGoals,
    File? profileImage,
  }) async {
    var request = http.MultipartRequest('POST', Uri.parse('$_baseUrl/update_settings'));
    request.headers['Authorization'] = 'Bearer $_apiToken';

    request.fields['user_id'] = userId.toString();
    if (fullName != null) request.fields['full_name'] = fullName;
    if (userPreference != null) request.fields['user_preference'] = userPreference;
    if (dailyLearningGoals != null) request.fields['daily_learning_goals'] = dailyLearningGoals;
    if (profileImage != null) {
      request.files.add(await http.MultipartFile.fromPath('profile_image', profileImage.path));
    }

    final response = await request.send();
    final responseBody = await http.Response.fromStream(response);
    final data = jsonDecode(responseBody.body);

    if (response.statusCode == 200 && data['status'] == true) {
      return data['user'];
    } else {
      throw Exception(data['message'] ?? 'Failed to update settings.');
    }

  }

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();
    if (await GoogleSignIn().isSignedIn()) {
      await GoogleSignIn().signOut();
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}