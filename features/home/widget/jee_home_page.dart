import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:notesmedia/features/jee/screens/create_test_page.dart';

class JeeHomePage extends StatelessWidget {
  const JeeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Define items for each section to build lists dynamically
    final List<Map<String, dynamic>> mockTestItems = [
      {
        'icon': Icons.tune,
        'title': "Create Your Own Test",
        'subtitle': "Pick topics, difficulty, and time limit.",
        'lightBgColor': const Color(0xFFd5f2ff),
        'lightIconColor': const Color(0xFF0c78db),
        'darkBgColor': const Color(0xFF113f6e).withOpacity(0.4),
        'darkIconColor': const Color(0xFF7dd0ff),
        'onTap': () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CreateTestPage()),
          );
        },
      },
      {
        'icon': Icons.auto_awesome_outlined,
        'title': "AI-Generated Test",
        'subtitle': "Auto-build tests from weak areas.",
        'lightBgColor': const Color(0xFFd5f2ff),
        'lightIconColor': const Color(0xFF0c78db),
        'darkBgColor': const Color(0xFF113f6e).withOpacity(0.4),
        'darkIconColor': const Color(0xFF7dd0ff),
        'poweredByText': "Powered by performance insights",
        'onTap': () => _showComingSoon(context, "AI-Generated Test"),
      }
    ];

    final List<Map<String, dynamic>> analyticsItems = [
      {
        'icon': Icons.gps_fixed,
        'title': "Accuracy %",
        'subtitle': "Track overall and topic-wise accuracy.",
        'lightBgColor': const Color(0xFFd1fae5),
        'lightIconColor': const Color(0xFF065f46),
        'darkBgColor': const Color(0xFF064e3b).withOpacity(0.4),
        'darkIconColor': const Color(0xFF6ee7b7),
        'onTap': () => _showComingSoon(context, "Accuracy Analytics"),
      },
      {
        'icon': Icons.timer_outlined,
        'title': "Time Spent Per Question",
        'subtitle': "Identify slow and fast topics.",
        'lightBgColor': const Color(0xFFe0e7ff),
        'lightIconColor': const Color(0xFF3730a3),
        'darkBgColor': const Color(0xFF312e81).withOpacity(0.4),
        'darkIconColor': const Color(0xFFa5b4fc),
        'onTap': () => _showComingSoon(context, "Time Analytics"),
      },
      {
        'icon': Icons.lightbulb_outline,
        'title': "Suggested Improvement Areas",
        'subtitle': "Get specific practice recommendations.",
        'lightBgColor': const Color(0xFFfef3c7),
        'lightIconColor': const Color(0xFF92400e),
        'darkBgColor': const Color(0xFF78350f).withOpacity(0.4),
        'darkIconColor': const Color(0xFFfcd34d),
        'onTap': () => _showComingSoon(context, "Improvement Areas"),
      },
    ];

    final List<Map<String, dynamic>> questionBankItems = [
      {
        'icon': Icons.archive_outlined,
        'title': "Topic-wise PYQs",
        'subtitle': "Filter by subject and year.",
        'lightBgColor': const Color(0xFFe0f2fe),
        'lightIconColor': const Color(0xFF075985),
        'darkBgColor': const Color(0xFF0c4a6e).withOpacity(0.4),
        'darkIconColor': const Color(0xFF7dd3fc),
        'onTap': () => _showComingSoon(context, "Topic-wise PYQs"),
      },
      {
        'icon': Icons.sticky_note_2_outlined,
        'title': "Important Formulas",
        'subtitle': "Concise, exam-ready references.",
        'lightBgColor': const Color(0xFFffe4e6),
        'lightIconColor': const Color(0xFF9f1239),
        'darkBgColor': const Color(0xFF881337).withOpacity(0.4),
        'darkIconColor': const Color(0xFFfda4af),
        'onTap': () => _showComingSoon(context, "Important Formulas"),
      },
    ];

    final List<Map<String, dynamic>> gamificationItems = [
      {
        'icon': Icons.event_available_outlined,
        'title': "Streaks",
        'subtitle': "Daily practice streak with reminders.",
        'lightBgColor': const Color(0xFFf7fee7),
        'lightIconColor': const Color(0xFF3f6212),
        'darkBgColor': const Color(0xFF365314).withOpacity(0.4),
        'darkIconColor': const Color(0xFFbef264),
        'onTap': () => _showComingSoon(context, "Streaks"),
      },
      {
        'icon': Icons.people_alt_outlined,
        'title': "Challenge a Friend",
        'subtitle': "Invite friends and compare scores.",
        'lightBgColor': const Color(0xFFfae8ff),
        'lightIconColor': const Color(0xFF701a75),
        'darkBgColor': const Color(0xFF701a75).withOpacity(0.4),
        'darkIconColor': const Color(0xFFf0abfc),
        'onTap': () => _showComingSoon(context, "Challenge a Friend"),
      },
    ];

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionHeader(context, "Mock Tests"),
          _buildCardList(context, mockTestItems),
          const SizedBox(height: 24),
          _buildSectionHeader(context, "Performance Analytics (AI)"),
          _buildCardList(context, analyticsItems),
          const SizedBox(height: 24),
          _buildSectionHeader(context, "Question Bank"),
          _buildCardList(context, questionBankItems),
          const SizedBox(height: 24),
          _buildSectionHeader(context, "Gamification"),
          _buildCardList(context, gamificationItems),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("$feature is coming soon!")),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8.0, 0, 8.0, 16.0),
      child: Text(
        title,
        style: GoogleFonts.poppins(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Theme.of(context).textTheme.bodyLarge?.color,
        ),
      ),
    );
  }

  Widget _buildCardList(
      BuildContext context, List<Map<String, dynamic>> items) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return _buildGlassCard(
          context,
          icon: item['icon'],
          title: item['title'],
          subtitle: item['subtitle'],
          lightBgColor: item['lightBgColor'],
          lightIconColor: item['lightIconColor'],
          darkBgColor: item['darkBgColor'],
          darkIconColor: item['darkIconColor'],
          tags: item['tags'],
          poweredByText: item['poweredByText'],
          onTap: item['onTap'],
        );
      },
    );
  }

  Widget _buildGlassCard(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required Color lightBgColor,
        required Color lightIconColor,
        required Color darkBgColor,
        required Color darkIconColor,
        VoidCallback? onTap,
        List<String>? tags,
        String? poweredByText,
      }) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDarkMode ? darkBgColor : lightBgColor;
    final iconColor = isDarkMode ? darkIconColor : lightIconColor;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      color: isDarkMode ? const Color(0x991e293b) : const Color(0xB3FFFFFF),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isDarkMode
              ? const Color(0x2694a3b8)
              : Colors.white.withOpacity(0.5),
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: iconColor, size: 22),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: isDarkMode ? Colors.grey[400] : Colors.grey[600],
                      ),
                    ),
                    if (tags != null && tags.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: tags
                            .map(
                              (tag) => Chip(
                            label: Text(
                              tag,
                              style: const TextStyle(fontSize: 10),
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 0,
                              vertical: 0,
                            ),
                            backgroundColor: isDarkMode
                                ? Colors.grey[800]
                                : Colors.grey[200],
                            side: BorderSide.none,
                          ),
                        )
                            .toList(),
                      )
                    ],
                    if (poweredByText != null) ...[
                      const SizedBox(height: 12),
                      Text(
                        poweredByText,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          color: Theme.of(context).colorScheme.primary,
                          fontWeight: FontWeight.w500,
                        ),
                      )
                    ]
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
