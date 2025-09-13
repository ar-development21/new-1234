import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:notesmedia/features/home/providers/home_provider.dart';
import 'package:notesmedia/features/profile/widgets/edit_profile_dialog.dart';
import 'package:notesmedia/features/profile/widgets/faq_tile.dart';
import 'package:notesmedia/features/profile/widgets/info_tile.dart';
import 'package:notesmedia/features/profile/widgets/preference_item.dart';
import 'package:notesmedia/features/profile/widgets/profile_header.dart';
import 'package:notesmedia/features/profile/widgets/section_card.dart';
import 'package:notesmedia/features/profile/widgets/theme_selector.dart';
import 'package:notesmedia/routes/routes.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _userName = 'Student Name';
  String _userEmail = 'student@example.com';
  String? _userPhotoUrl;
  String _dailyLearningGoals = 'Not set';
  bool _isLoading = true;
  String? _errorMessage;
  String _appVersion = '';

  @override
  void initState() {
    super.initState();
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    await _loadUserData();
    await _loadAppVersion();
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _loadAppVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _appVersion = 'Version ${packageInfo.version}';
      });
    }
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _userName = prefs.getString('userName') ?? 'Student Name';
        _userEmail = prefs.getString('userEmail') ?? 'student@example.com';
        _userPhotoUrl = prefs.getString('userPhotoUrl');
        _dailyLearningGoals =
            prefs.getString('dailyLearningGoals') ?? 'Not set';
      });
    }
  }

  Future<void> _updateUserSettings({
    required int userId,
    String? fullName,
    String? userPreference,
    String? dailyLearningGoals,
    File? profileImage,
  }) async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('https://notesmedia.in/api/user/update_settings'),
      );
      request.headers['Authorization'] =
      'Bearer oQtB7vmaH0W8mEuxbx3bWElxIK8jzqDfZvj7md5yXzjz12wwz18baUCgXIkR2RoG';

      request.fields['user_id'] = userId.toString();
      if (fullName != null) request.fields['full_name'] = fullName;
      if (userPreference != null)
        request.fields['user_preference'] = userPreference;
      if (dailyLearningGoals != null)
        request.fields['daily_learning_goals'] = dailyLearningGoals;
      if (profileImage != null) {
        request.files.add(await http.MultipartFile.fromPath(
            'profile_image', profileImage.path));
      }

      final response = await request.send();
      final responseBody = await http.Response.fromStream(response);
      final data = jsonDecode(responseBody.body);

      if (response.statusCode == 200 && data['status'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(
            'userName', data['user']['full_name'] ?? _userName);
        await prefs.setString(
            'userEmail', data['user']['email'] ?? _userEmail);
        await prefs.setString(
            'userPhotoUrl', data['user']['profile_image'] ?? '');
        await prefs.setString('dailyLearningGoals',
            data['user']['daily_learning_goals'] ?? 'Not set');

        final newPreference = data['user']['user_preference'] ?? 'Not set';
        if (context.mounted) {
          await Provider.of<PreferenceProvider>(context, listen: false)
              .updatePreference(newPreference);
        }

        await _loadUserData(); // Reload all data
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "Settings updated successfully!",
                style: GoogleFonts.poppins(
                    color: Theme.of(context).colorScheme.onPrimary),
              ),
              backgroundColor: Theme.of(context).colorScheme.primary,
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }
      } else {
        setState(() {
          _errorMessage = data['message'] ?? 'Failed to update settings.';
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Error: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  void _showEditDialog() {
    final userPreference =
        Provider.of<PreferenceProvider>(context, listen: false).userPreference;
    showDialog(
      context: context,
      builder: (context) => EditProfileDialog(
        initialFullName: _userName,
        initialDailyLearningGoals: _dailyLearningGoals == 'Not set'
            ? ''
            : _dailyLearningGoals.replaceAll(' hours', ''),
        initialProfileImage: _userPhotoUrl,
        initialPreference: userPreference == 'Not set' ? null : userPreference,
        onSave: (fullName, dailyLearningGoals, profileImage, preference) async {
          final prefs = await SharedPreferences.getInstance();
          final userId = prefs.getInt('userId') ?? 0;
          if (userId == 0) {
            setState(() {
              _errorMessage = "Invalid user ID. Please log in again.";
            });
            return;
          }
          await _updateUserSettings(
            userId: userId,
            fullName: fullName,
            userPreference: preference,
            dailyLearningGoals: dailyLearningGoals.isNotEmpty
                ? '$dailyLearningGoals hours'
                : null,
            profileImage: profileImage,
          );
        },
      ),
    );
  }

  Future<void> _logout() async {
    try {
      await FirebaseAuth.instance.signOut();
      if (await GoogleSignIn().isSignedIn()) {
        await GoogleSignIn().signOut();
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear();

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("You have been logged out successfully.",
                style: GoogleFonts.poppins(color: Colors.white)),
            backgroundColor: Colors.green,
            behavior: SnackBarBehavior.floating,
          ),
        );

        Get.offAllNamed(TRoutes.signIn);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error logging out: ${e.toString()}",
                style: GoogleFonts.poppins(color: Colors.white)),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not launch $url')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final userPreference =
        Provider.of<PreferenceProvider>(context).userPreference;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Profile',
            style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
      ),
      body: _isLoading
          ? Center(
          child: CircularProgressIndicator(
              color: Theme.of(context).colorScheme.primary))
          : SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .error
                          .withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: Theme.of(context)
                              .colorScheme
                              .error
                              .withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline,
                            color: Theme.of(context).colorScheme.error),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            _errorMessage!,
                            style: GoogleFonts.poppins(
                                fontSize: 14,
                                color:
                                Theme.of(context).colorScheme.error),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ProfileHeader(
                userName: _userName,
                userEmail: _userEmail,
                userPhotoUrl: _userPhotoUrl,
                onEdit: _showEditDialog,
                isDarkMode: isDarkMode,
              ),
              const SizedBox(height: 24),
              SectionCard(
                isDarkMode: isDarkMode,
                title: "Study Preferences",
                children: [
                  PreferenceItem(
                      icon: Icons.school,
                      title: "Preferred Course",
                      value: userPreference),
                  PreferenceItem(
                      icon: Icons.timer,
                      title: "Daily Study Goal",
                      value: _dailyLearningGoals),
                ],
              ),
              const SizedBox(height: 16),
              SectionCard(
                isDarkMode: isDarkMode,
                title: "App Appearance",
                children: const [
                  ThemeSelector(),
                ],
              ),
              const SizedBox(height: 16),
              SectionCard(
                  isDarkMode: isDarkMode,
                  title: "About & Support",
                  children: [
                    InfoTile(
                        icon: Icons.info_outline,
                        title: "About NotesMedia",
                        onTap: () => _launchURL(
                            'https://notesmedia.in/about-us')),
                    const FaqTile(),
                    InfoTile(
                        icon: Icons.email_outlined,
                        title: "Contact Us",
                        onTap: () => _launchURL(
                            'mailto:support@notesmedia.in')),
                    InfoTile(
                        icon: Icons.privacy_tip_outlined,
                        title: "Privacy Policy",
                        onTap: () => _launchURL(
                            'https://notesmedia.in/privacy-policy')),
                    InfoTile(
                        icon: Icons.description_outlined,
                        title: "Terms of Service",
                        onTap: () => _launchURL(
                            'https://notesmedia.in/terms-and-conditions')),
                  ]),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24.0),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _logout,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context)
                          .colorScheme
                          .error
                          .withOpacity(0.1),
                      foregroundColor:
                      Theme.of(context).colorScheme.error,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    icon: const Icon(Icons.logout, size: 20),
                    label: Text("Logout",
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600)),
                  ),
                ),
              ),
              Center(
                child: Text(
                  _appVersion,
                  style: GoogleFonts.poppins(
                      fontSize: 12, color: Colors.grey[500]),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

