import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RasHomePage extends StatelessWidget {
  const RasHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> rasFeatures = [
      {
        'title': "Rajasthan Special",
        'subtitle': "History, Geography, Polity",
        'icon': Icons.location_city_rounded,
        'color1': const Color(0xFF4A90E2),
        'color2': const Color(0xFF50E3C2),
        'page': null,
      },
      {
        'title': "Current Affairs",
        'subtitle': "Monthly capsules",
        'icon': Icons.calendar_today_rounded,
        'color1': const Color(0xFF8B5CF6),
        'color2': const Color(0xFFEC4899),
        'page': null,
      },
      {
        'title': "Previous Year Papers",
        'subtitle': "With detailed solutions",
        'icon': Icons.history_edu_rounded,
        'color1': const Color(0xFF10B981),
        'color2': const Color(0xFF6EE7B7),
        'page': null,
      },
      {
        'title': "Revision Flashcards",
        'subtitle': "Swipe to revise",
        'icon': Icons.style_rounded,
        'color1': const Color(0xFFF59E0B),
        'color2': const Color(0xFFFBBF24),
        'page': null,
      },
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4.0, 0, 4.0, 16.0),
              child: Text(
                "Key Features",
                style: GoogleFonts.poppins(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                ),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: rasFeatures.length,
              itemBuilder: (context, index) {
                final feature = rasFeatures[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: _buildRasCard(
                    context,
                    title: feature['title'],
                    subtitle: feature['subtitle'],
                    icon: feature['icon'],
                    color1: feature['color1'],
                    color2: feature['color2'],
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text("${feature['title']} is coming soon!")),
                      );
                    },
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRasCard(BuildContext context,
      {required String title,
        required String subtitle,
        required IconData icon,
        required Color color1,
        required Color color2,
        VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shadowColor: color1.withOpacity(0.4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              colors: [color1, color2],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.white.withOpacity(0.2),
                  child: Icon(icon, color: Colors.white, size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
