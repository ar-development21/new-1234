import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileDialog extends StatefulWidget {
  final String initialFullName;
  final String initialDailyLearningGoals;
  final String? initialProfileImage;
  final String? initialPreference;
  final Function(String, String, File?, String?) onSave;

  const EditProfileDialog({
    super.key,
    required this.initialFullName,
    required this.initialDailyLearningGoals,
    this.initialProfileImage,
    this.initialPreference,
    required this.onSave,
  });

  @override
  State<EditProfileDialog> createState() => _EditProfileDialogState();
}

class _EditProfileDialogState extends State<EditProfileDialog> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _dailyLearningGoalsController =
  TextEditingController();
  String? _selectedPreference;
  File? _selectedImage;
  String? _errorMessage;
  bool _isSaving = false;
  final ImagePicker _picker = ImagePicker();

  final List<String> _courses = ['B.C.A', 'B.Tech', 'JEE Main', 'JEE Advance', 'RAS', 'SSC'];

  @override
  void initState() {
    super.initState();
    _fullNameController.text = widget.initialFullName;
    _dailyLearningGoalsController.text = widget.initialDailyLearningGoals;
    _selectedPreference = widget.initialPreference;
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _dailyLearningGoalsController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor:
                    Theme.of(context).colorScheme.primary.withOpacity(0.1),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: _selectedImage != null
                          ? Image.file(
                        _selectedImage!,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                      )
                          : (widget.initialProfileImage != null &&
                          widget.initialProfileImage!.isNotEmpty
                          ? Image.network(
                        widget.initialProfileImage!,
                        width: 100,
                        height: 100,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Container(
                              color: Theme.of(context)
                                  .colorScheme
                                  .surfaceVariant,
                              child: Icon(
                                Icons.person,
                                size: 50,
                                color: Theme.of(context)
                                    .colorScheme
                                    .onSurfaceVariant,
                              ),
                            ),
                      )
                          : Container(
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceVariant,
                        child: Icon(
                          Icons.person,
                          size: 50,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurfaceVariant,
                        ),
                      )),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.primary,
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: Theme.of(context).cardColor, width: 2),
                        ),
                        child: Icon(Icons.camera_alt,
                            size: 16,
                            color: Theme.of(context).colorScheme.onPrimary),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text("Edit Profile",
                  style: GoogleFonts.poppins(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 24),
              if (_errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: Text(_errorMessage!,
                      style: GoogleFonts.poppins(
                          color: Theme.of(context).colorScheme.error)),
                ),
              TextField(
                controller: _fullNameController,
                decoration: InputDecoration(
                  labelText: "Full Name",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _dailyLearningGoalsController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: "Daily Study Goal (hours)",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedPreference,
                decoration: InputDecoration(
                  labelText: "Course",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                items: _courses
                    .map((course) =>
                    DropdownMenuItem(value: course, child: Text(course)))
                    .toList(),
                onChanged: (value) => setState(() => _selectedPreference = value),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSaving
                      ? null
                      : () {
                    final fullName = _fullNameController.text.trim();
                    final dailyLearningGoals =
                    _dailyLearningGoalsController.text.trim();

                    if (fullName.isEmpty) {
                      setState(
                              () => _errorMessage = "Full name is required.");
                      return;
                    }
                    if (_selectedPreference == null) {
                      setState(
                              () => _errorMessage = "Please select a course.");
                      return;
                    }

                    setState(() => _isSaving = true);
                    widget.onSave(fullName, dailyLearningGoals,
                        _selectedImage, _selectedPreference);
                    Navigator.of(context).pop();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: _isSaving
                      ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor:
                          AlwaysStoppedAnimation<Color>(Colors.white)))
                      : Text("Save Changes",
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
