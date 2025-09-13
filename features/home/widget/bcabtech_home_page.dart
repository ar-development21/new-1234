import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:notesmedia/features/course/screens/course_topics_screen.dart';
import 'package:notesmedia/utils/helpers/sliding_gradient_transform.dart';

class BcaBTechHomePage extends StatefulWidget {
  const BcaBTechHomePage({super.key});

  @override
  State<BcaBTechHomePage> createState() => _BcaBTechHomePageState();
}

class _BcaBTechHomePageState extends State<BcaBTechHomePage>
    with TickerProviderStateMixin {
  List<dynamic> _apiData = [];
  bool _isLoading = true;
  bool _hasError = false;

  late AnimationController _listAnimationController;
  late AnimationController _shimmerController;

  final Map<String, IconData> _iconMap = {
    'computer': Icons.computer_rounded,
    'engineering': Icons.engineering_rounded,
    'book': Icons.book_rounded,
    'school': Icons.school_rounded,
    'storage': Icons.storage_rounded,
    'code': Icons.code_rounded,
    'data_object': Icons.data_object_rounded,
    'settings': Icons.settings_rounded,
    'image': Icons.image_rounded,
    'security': Icons.security_rounded,
    'network_check': Icons.network_check_rounded,
    'perm_media': Icons.perm_media_rounded,
    'account_balance': Icons.account_balance_rounded,
    'cloud': Icons.cloud_rounded,
    'phone_iphone': Icons.phone_iphone_rounded,
    'shopping_cart': Icons.shopping_cart_rounded,
    'chat': Icons.chat_rounded,
    'table_chart': Icons.table_chart_rounded,
    'web': Icons.web_rounded,
    'android': Icons.android_rounded,
  };

  @override
  void initState() {
    super.initState();
    _listAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _shimmerController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
    _fetchApiData();
  }

  @override
  void dispose() {
    _listAnimationController.dispose();
    _shimmerController.dispose();
    super.dispose();
  }

  Future<void> _fetchApiData() async {
    const apiUrl = 'https://notesmedia.in/api/get_courses';
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (mounted) {
        if (response.statusCode == 200) {
          final jsonData = jsonDecode(response.body);
          if (jsonData['status'] == 'success') {
            setState(() => _apiData = jsonData['data']);
            _listAnimationController.forward();
          } else {
            setState(() => _hasError = true);
          }
        } else {
          setState(() => _hasError = true);
        }
      }
    } catch (e) {
      if (mounted) setState(() => _hasError = true);
    }

    if (mounted) setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Featured Courses",
          style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).textTheme.bodyLarge!.color),
        ),
        const SizedBox(height: 20),
        _buildBodyContent(context),
      ],
    );
  }

  Widget _buildBodyContent(BuildContext context) {
    if (_isLoading) return _buildShimmerLoading();
    if (_hasError) return _buildErrorState(context);
    if (_apiData.isEmpty) return _buildEmptyState(context);
    return _buildCourseList();
  }

  Widget _buildCourseList() {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: _apiData.length,
      itemBuilder: (context, index) {
        final item = _apiData[index];
        final iconData = _iconMap[item['icon_name']] ?? Icons.book_rounded;
        final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: _listAnimationController,
            curve: Interval((1 / _apiData.length) * index, 1.0,
                curve: Curves.easeOut),
          ),
        );
        return AnimatedBuilder(
          animation: _listAnimationController,
          builder: (context, child) {
            return FadeTransition(
              opacity: animation,
              child: Transform.translate(
                offset: Offset(0.0, 50 * (1.0 - animation.value)),
                child: child,
              ),
            );
          },
          child: _buildCourseListItem(context, item, iconData),
        );
      },
    );
  }

  Widget _buildCourseListItem(
      BuildContext context, dynamic item, IconData iconData) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
            color: isDarkMode
                ? Theme.of(context).dividerColor
                : Colors.grey[200]!),
      ),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CourseTopicsScreen(
              courseId: item['id'],
              courseName: item['course_name'],
            ),
          ),
        ),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundColor: isDarkMode
                    ? const Color(0xFF334155)
                    : Theme.of(context).primaryColor.withOpacity(0.1),
                child: Icon(iconData,
                    size: 28, color: Theme.of(context).primaryColor),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['course_name'],
                      style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).textTheme.bodyLarge!.color),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item['short_description'].isEmpty
                          ? "Tap to explore this course"
                          : item['short_description'],
                      style:
                      GoogleFonts.poppins(fontSize: 13, color: Colors.grey[600]),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.arrow_forward_ios_rounded,
                  size: 16, color: Colors.grey[400]),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerLoading() {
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
      child: Column(
        children: List.generate(3, (index) => _buildShimmerPlaceholder()),
      ),
    );
  }

  Widget _buildShimmerPlaceholder() {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                    width: double.infinity, height: 16, color: Colors.grey[300]),
                const SizedBox(height: 8),
                Container(width: 150, height: 14, color: Colors.grey[300]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cloud_off_rounded, size: 60, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              "Something Went Wrong",
              style:
              GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              "We couldn't load the content. Please check your connection.",
              style: GoogleFonts.poppins(color: Colors.grey[600]),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _fetchApiData,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text("Try Again"),
              style: ElevatedButton.styleFrom(
                foregroundColor: Colors.white,
                backgroundColor: Theme.of(context).primaryColor,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off_rounded, size: 60, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text("No Courses Found",
                style: GoogleFonts.poppins(
                    fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text(
                "There's no featured content available right now. Please check back later!",
                style: GoogleFonts.poppins(color: Colors.grey[600]),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
