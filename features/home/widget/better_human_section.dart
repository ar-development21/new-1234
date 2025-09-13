import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:notesmedia/utils/helpers/sliding_gradient_transform.dart';

class BetterHumanSection extends StatefulWidget {
  const BetterHumanSection({super.key});

  @override
  State<BetterHumanSection> createState() => _BetterHumanSectionState();
}

class _BetterHumanSectionState extends State<BetterHumanSection>
    with TickerProviderStateMixin {
  Map<String, dynamic>? _betterHumanData;
  bool _isBetterHumanLoading = true;
  bool _hasBetterHumanError = false;
  late AnimationController _shimmerController;

  @override
  void initState() {
    super.initState();
    _fetchBetterHumanData();
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  Future<void> _fetchBetterHumanData() async {
    if (!mounted) return;
    setState(() {
      _isBetterHumanLoading = true;
      _hasBetterHumanError = false;
    });

    const apiUrl = 'https://notesmedia.in/api/better_human';
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (mounted) {
        if (response.statusCode == 200) {
          final jsonData = jsonDecode(response.body);
          if (jsonData['status'] == 'success') {
            setState(() {
              _betterHumanData = jsonData['data'];
            });
          } else {
            setState(() => _hasBetterHumanError = true);
          }
        } else {
          setState(() => _hasBetterHumanError = true);
        }
      }
    } catch (e) {
      if (mounted) setState(() => _hasBetterHumanError = true);
    }
    if (mounted) setState(() => _isBetterHumanLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_isBetterHumanLoading) {
      return AnimatedBuilder(
        animation: _shimmerController,
        builder: (context, child) {
          final isDarkMode = Theme.of(context).brightness == Brightness.dark;
          final gradient = LinearGradient(
            colors: isDarkMode
                ? [
              const Color(0xFF1e293b),
              const Color(0xFF334155),
              const Color(0xFF1e293b)
            ]
                : [Colors.grey[200]!, Colors.grey[300]!, Colors.grey[200]!],
            stops: const [0.1, 0.5, 0.9],
            begin: const Alignment(-1.0, -0.3),
            end: const Alignment(1.0, 0.3),
            tileMode: TileMode.clamp,
            transform: SlidingGradientTransform(percent: _shimmerController.value),
          );
          return ShaderMask(
            blendMode: BlendMode.srcIn,
            shaderCallback: (bounds) => gradient.createShader(bounds),
            child: child,
          );
        },
        child: _buildBetterHumanShimmerPlaceholder(),
      );
    }

    if (_hasBetterHumanError || _betterHumanData == null) {
      return const SizedBox.shrink();
    }

    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final quote = _betterHumanData!['quote'] ?? "No quote available.";
    final author = _betterHumanData!['author'] ?? "Unknown";

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDarkMode
                ? [const Color(0xFF3B0764), const Color(0xFF2D2A4A)]
                : [const Color(0xFFF3E5F5), const Color(0xFFE8EAF6)],
            begin: const Alignment(-1.0, -1.0),
            end: const Alignment(1.0, 1.0),
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -80,
              right: -80,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: (isDarkMode
                      ? Colors.purple.shade300
                      : Colors.purple.shade200)
                      .withOpacity(0.3),
                ),
              ),
            ),
            Padding(
              padding:
              const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "BETTER HUMAN",
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.5,
                      color:
                      isDarkMode ? Colors.purple[200] : Colors.purple[800],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Container(
                    width: 40,
                    height: 3,
                    decoration: BoxDecoration(
                      color:
                      isDarkMode ? Colors.purple[200] : Colors.purple[800],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Icon(
                          Icons.format_quote_rounded,
                          color: (isDarkMode ? Colors.white : Colors.black)
                              .withOpacity(0.3),
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          quote,
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            height: 1.6,
                            fontWeight: FontWeight.w500,
                            color: isDarkMode
                                ? Colors.white.withOpacity(0.95)
                                : const Color(0xFF1F2937),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      "- $author",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                        color: (isDarkMode ? Colors.white : Colors.black)
                            .withOpacity(0.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBetterHumanShimmerPlaceholder() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor.withOpacity(0.5),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 120,
            height: 16,
            color: Colors.white,
          ),
          const SizedBox(height: 4),
          Container(
            width: 40,
            height: 3,
            color: Colors.white,
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 4.0),
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                        width: double.infinity, height: 16, color: Colors.white),
                    const SizedBox(height: 8),
                    Container(
                        width: double.infinity, height: 16, color: Colors.white),
                    const SizedBox(height: 8),
                    Container(width: 150, height: 16, color: Colors.white),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
