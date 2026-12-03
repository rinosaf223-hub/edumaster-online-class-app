import 'package:firstproject/educationapp/ailess.dart';
import 'package:firstproject/educationapp/homescreen.dart';
import 'package:firstproject/educationapp/lesson.dart';
import 'package:firstproject/educationapp/marklesson.dart';
import 'package:firstproject/educationapp/notificationpage.dart';
import 'package:firstproject/educationapp/profile.dart';
import 'package:firstproject/educationapp/pythonless.dart';
import 'package:firstproject/educationapp/wishlist.dart';
import 'package:flutter/material.dart';

class MyCoursesScreen extends StatelessWidget {
  const MyCoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFC),
      body: Column(
        children: [
          // 1. TOP ORANGE CURVED HEADER
          _buildTopHeader(context),

          // Scrollable Course List
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 14),

                  // 2. "CONTINUE LEARNING" SECTION HEADING
                  _buildSectionHeader(),

                  const SizedBox(height: 12),

                  // 3. COURSE PROGRESS CARDS
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      children: [
                        // Card 1: Flutter Development
                        _buildCourseCard(
                          context: context,
                          title: "Flutter Development",
                          lessons: "11 Lessons",
                          progress: 0.65,
                          progressText: "65%",
                          nextTopic: "Next: State Management",
                          nextTopicBg: const Color(0xFFE8F1FF),
                          nextTopicColor: const Color(0xFF2979FF),
                          icon: Icons.flutter_dash,
                          iconBg: const Color(0xFFE8F1FF),
                          iconColor: const Color(0xFF02569B),
                          page: const LessonScreen(),
                          rightDoodle: Icons.phone_android_rounded,
                        ),

                        const SizedBox(height: 12),

                        // Card 2: Python Programming
                        _buildCourseCard(
                          context: context,
                          title: "Python Programming",
                          lessons: "6 Lessons",
                          progress: 0.30,
                          progressText: "30%",
                          nextTopic: "Next: Functions",
                          nextTopicBg: const Color(0xFFFFF7E6),
                          nextTopicColor: const Color(0xFFFF9800),
                          icon: Icons.code_rounded,
                          iconBg: const Color(0xFFFFF7E6),
                          iconColor: const Color(0xFFFF9800),
                          page: const Pythonless(),
                          rightDoodle: Icons.laptop_chromebook_rounded,
                        ),

                        const SizedBox(height: 12),

                        // Card 3: Artificial Intelligence
                        _buildCourseCard(
                          context: context,
                          title: "Artificial Intelligence",
                          lessons: "6 Lessons",
                          progress: 0.10,
                          progressText: "10%",
                          nextTopic: "Next: Introduction to AI",
                          nextTopicBg: const Color(0xFFF1EBFB),
                          nextTopicColor: const Color(0xFF7C4DFF),
                          icon: Icons.smart_toy_outlined,
                          iconBg: const Color(0xFFF1EBFB),
                          iconColor: const Color(0xFF7C4DFF),
                          page: const Ailess(),
                          rightDoodle: Icons.psychology_outlined,
                        ),

                        const SizedBox(height: 12),

                        // Card 4: Digital Marketing
                        _buildCourseCard(
                          context: context,
                          title: "Digital Marketing",
                          lessons: "6 Lessons",
                          progress: 0.75,
                          progressText: "75%",
                          nextTopic: "Next: SEO Strategies",
                          nextTopicBg: const Color(0xFFFFEEF3),
                          nextTopicColor: const Color(0xFFE91E63),
                          icon: Icons.campaign_rounded,
                          iconBg: const Color(0xFFFFEEF3),
                          iconColor: const Color(0xFFE91E63),
                          page: const Marklesson(),
                          rightDoodle: Icons.trending_up_rounded,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // 4. "KEEP GOING!" MOTIVATION FOOTER BANNER
                  _buildMotivationBanner(),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),

      // 5. BOTTOM NAVIGATION BAR
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  // 1. Top Orange Header Widget
  Widget _buildTopHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFF5722), Color(0xFFF15122)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          16,
          MediaQuery.of(context).padding.top + 8,
          16,
          16,
        ),
        child: Row(
          children: [
            // Back Button
            GestureDetector(
              onTap: () {
                if (Navigator.canPop(context)) {
                  Navigator.pop(context);
                } else {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                }
              },
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.arrow_back_rounded,
                  color: Color(0xFF1E2022),
                  size: 20,
                ),
              ),
            ),

            // Centered Title and Subtitle
            Expanded(
              child: Column(
                children: [
                  const Text(
                    "My Courses",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "Continue your journey of learning",
                    style: TextStyle(
                      fontSize: 11.5,
                      color: Colors.white.withValues(alpha: 0.85),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            // White Notification Bell with Unread Dot
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const NotificationScreen(),
                  ),
                );
              },
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Icon(
                      Icons.notifications_none_rounded,
                      color: Color(0xFF1E2022),
                      size: 21,
                    ),
                    Positioned(
                      top: 9,
                      right: 10,
                      child: Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF5722),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 2. "Continue Learning" Section Header
  Widget _buildSectionHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          // Open Book Circle Badge
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: Color(0xFFFFF0EB),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: Color(0xFFFF5722),
              size: 20,
            ),
          ),

          const SizedBox(width: 10),

          // Title and Subtitle
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Continue Learning",
                style: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1E2022),
                  letterSpacing: -0.2,
                ),
              ),
              SizedBox(height: 2),
              Text(
                "Pick up where you left off",
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFF8C93A4),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // 3. Course Progress Card Widget
  Widget _buildCourseCard({
    required BuildContext context,
    required String title,
    required String lessons,
    required double progress,
    required String progressText,
    required String nextTopic,
    required Color nextTopicBg,
    required Color nextTopicColor,
    required IconData icon,
    required Color iconBg,
    required Color iconColor,
    required Widget page,
    required IconData rightDoodle,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 14,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Row: Course Icon + Title + Lessons + Right Illustration + Menu Dot
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category Icon
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: iconBg,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(icon, color: iconColor, size: 24),
                ),

                const SizedBox(width: 12),

                // Title + Lessons Count
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1E2022),
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          const Icon(
                            Icons.folder_open_rounded,
                            size: 13,
                            color: Color(0xFFA0A5BA),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            lessons,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF8C93A4),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Right Illustration Decorative Pill
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: iconBg,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    rightDoodle,
                    color: iconColor.withValues(alpha: 0.7),
                    size: 18,
                  ),
                ),

                const SizedBox(width: 4),

                // Three dots menu
                const Icon(
                  Icons.more_vert_rounded,
                  color: Color(0xFFA0A5BA),
                  size: 20,
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Progress Header Row: "Progress" label + "65%"
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Progress",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF8C93A4),
                  ),
                ),
                Text(
                  progressText,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFFFF5722),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 6),

            // Linear Progress Bar
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                backgroundColor: const Color(0xFFF0F0F0),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFFFF5722),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Action Bottom Row: "Continue" Button + "Next: ..." Topic Pill
            Row(
              children: [
                // "Continue" Pill Button
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFFFF5722),
                      width: 1.3,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF5722).withValues(alpha: 0.12),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(
                        Icons.play_circle_fill_rounded,
                        color: Color(0xFFFF5722),
                        size: 15,
                      ),
                      SizedBox(width: 5),
                      Text(
                        "Continue",
                        style: TextStyle(
                          color: Color(0xFFFF5722),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                // "Next: ..." Topic Pill Tag
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: nextTopicBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      nextTopic,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: nextTopicColor,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 4. "Keep Going!" Motivation Banner Widget
  Widget _buildMotivationBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFF6F0), Color(0xFFFFECE5)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF5722).withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Trophy Cup Circle Badge
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: Color(0xFFFF5722),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.emoji_events_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          // Motivation Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: const TextSpan(
                    style: TextStyle(
                      fontSize: 12.5,
                      color: Color(0xFF1E2022),
                      letterSpacing: -0.2,
                    ),
                    children: [
                      TextSpan(
                        text: "Keep Going! ",
                        style: TextStyle(fontWeight: FontWeight.w800),
                      ),
                      TextSpan(
                        text: "You're doing great",
                        style: TextStyle(
                          color: Color(0xFF7A7D85),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  "Complete more lessons and achieve your goals.",
                  style: TextStyle(
                    fontSize: 10.5,
                    color: Color(0xFF7A7D85),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 6),

          // Medal / Checklist Icon
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFFFFEFE9),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.task_alt_rounded,
              color: Color(0xFFFF5722),
              size: 18,
            ),
          ),
        ],
      ),
    );
  }

  // 5. Bottom Navigation Bar
  Widget _buildBottomNavigationBar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildBottomNavItem(
                icon: Icons.home_rounded,
                isSelected: false,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                },
              ),
              _buildBottomNavItem(
                icon: Icons.menu_book_rounded,
                isSelected: true,
                onTap: () {},
              ),
              _buildBottomNavItem(
                icon: Icons.favorite_border_rounded,
                isSelected: false,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WishlistScreen(),
                    ),
                  );
                },
              ),
              _buildBottomNavItem(
                icon: Icons.person_outline_rounded,
                isSelected: false,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ProfileScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavItem({
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Icon(
          icon,
          size: 26,
          color: isSelected ? const Color(0xFFFF5722) : const Color(0xFFA0A5BA),
        ),
      ),
    );
  }
}
