import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:notesmedia/features/home/providers/home_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PreferenceDialog extends StatefulWidget {
  final VoidCallback onPreferenceSaved;
  const PreferenceDialog({super.key, required this.onPreferenceSaved});

  @override
  State<PreferenceDialog> createState() => _PreferenceDialogViewState();
}

class _PreferenceDialogViewState extends State<PreferenceDialog> {
  String? _selectedPreference;
  bool _isSaving = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _loadExistingPreference();
  }

  Future<void> _loadExistingPreference() async {
    final prefs = await SharedPreferences.getInstance();
    final storedPreference = prefs.getString('userPreference');
    if (storedPreference != null && storedPreference.isNotEmpty) {
      setState(() {
        _selectedPreference = storedPreference;
      });
    }
  }

  Future<void> _savePreferences() async {
    if (_selectedPreference == null) {
      setState(() => _errorMessage = "Please select a preference");
      return;
    }

    setState(() {
      _isSaving = true;
      _errorMessage = null;
    });

    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getInt('userId') ?? 0;

    if (userId == 0) {
      setState(() {
        _errorMessage = "Invalid user ID. Please log in again.";
        _isSaving = false;
      });
      return;
    }

    try {
      final response = await http.post(
        Uri.parse('https://notesmedia.in/api/user/user_preference'),
        headers: {
          "Content-Type": "application/json",
          "Authorization":
          "Bearer oQtB7vmaH0W8mEuxbx3bWElxIK8jzqDfZvj7md5yXzjz12wwz18baUCgXIkR2RoG",
        },
        body: jsonEncode({
          "user_id": userId,
          "user_preference": _selectedPreference,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == true) {
        final newPreference =
            data['user']['user_preference'] ?? _selectedPreference!;
        if (mounted) {
          await Provider.of<PreferenceProvider>(context, listen: false)
              .updatePreference(newPreference);
        }

        setState(() => _errorMessage = null);
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                data['message'] ?? "Preference saved!",
                style: GoogleFonts.poppins(color: Colors.white),
              ),
              backgroundColor: Theme.of(context).primaryColor,
              duration: const Duration(seconds: 2),
            ),
          );
          Navigator.of(context).pop();
          widget.onPreferenceSaved();
        }
      } else {
        setState(
                () => _errorMessage = data['message'] ?? "Failed to save preference");
      }
    } catch (e) {
      setState(() => _errorMessage = "Error: $e");
    } finally {
      if (mounted) {
        setState(() => _isSaving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: Theme.of(context).cardColor,
      contentPadding: const EdgeInsets.all(0),
      content: Container(
        width: double.maxFinite,
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.school,
                  color: Theme.of(context).primaryColor,
                  size: 32,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                "Welcome to NotesMedia!",
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Select your learning preference to personalize your experience:",
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  color: Theme.of(context).textTheme.titleMedium?.color,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              if (_errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(
                    _errorMessage!,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Theme.of(context).colorScheme.error,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              _buildPreferenceOption(title: "B.C.A", icon: Icons.computer),
              _buildPreferenceOption(title: "B.Tech", icon: Icons.engineering),
              _buildPreferenceOption(title: "JEE", icon: Icons.school_outlined),
              _buildPreferenceOption(title: "RAS", icon: Icons.gavel_rounded),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selectedPreference == null || _isSaving
                      ? null
                      : _savePreferences,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                  child: _isSaving
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor:
                      AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                      : Text(
                    "Save Preference",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPreferenceOption({
    required String title,
    required IconData icon,
  }) {
    final isSelected = _selectedPreference == title;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _selectedPreference = isSelected ? null : title;
            });
          },
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? Theme.of(context).primaryColor.withOpacity(0.1)
                  : Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : (isDarkMode
                    ? Theme.of(context).dividerColor
                    : Colors.grey[200]!),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isSelected
                      ? Theme.of(context).primaryColor
                      : Theme.of(context).textTheme.bodyMedium?.color,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Theme.of(context).textTheme.bodyLarge!.color,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                Radio<String>(
                  value: title,
                  groupValue: _selectedPreference,
                  onChanged: (value) {
                    setState(() {
                      _selectedPreference = value;
                    });
                  },
                  activeColor: Theme.of(context).primaryColor,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
