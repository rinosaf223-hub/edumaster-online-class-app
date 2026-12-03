import 'package:firstproject/educationapp/coursedet.dart';
import 'package:firstproject/educationapp/homescreen.dart';
import 'package:firstproject/educationapp/marketting.dart';
import 'package:firstproject/educationapp/mycourse.dart';
import 'package:firstproject/educationapp/profile.dart';
import 'package:firstproject/educationapp/python.dart';
import 'package:firstproject/educationapp/staffs.dart';
import 'package:firstproject/educationapp/wishlist.dart';
import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  // Today's notifications
  final List<Map<String, dynamic>> _todayNotifications = [
    {
      "id": "t1",
      "title": "New Lesson Available",
      "time": "10:30 AM",
      "bodyPart1":
          "A new lesson \"State Management in Flutter\" has been added in your ",
      "highlight": "Flutter Development",
      "bodyPart2": " course.",
      "highlightColor": const Color(0xFFFF5722),
      "icon": Icons.play_arrow_rounded,
      "iconBg": const Color(0xFFFFEFE9),
      "iconColor": const Color(0xFFFF5722),
      "isUnread": true,
      "page": const CourseDetailsScreen(),
    },
    {
      "id": "t2",
      "title": "Upcoming Live Class",
      "time": "09:15 AM",
      "bodyPart1": "Your live class \"",
      "highlight": "Python Functions",
      "bodyPart2": "\" is scheduled tomorrow at 7:00 PM.",
      "highlightColor": const Color(0xFF2979FF),
      "icon": Icons.calendar_month_rounded,
      "iconBg": const Color(0xFFE8F1FF),
      "iconColor": const Color(0xFF2979FF),
      "isUnread": true,
      "page": const Python(),
    },
    {
      "id": "t3",
      "title": "Certificate Earned",
      "time": "08:45 AM",
      "bodyPart1": "Congratulations! You have earned a certificate in \"",
      "highlight": "Introduction to AI",
      "bodyPart2": "\".",
      "highlightColor": const Color(0xFF00C853),
      "icon": Icons.workspace_premium_rounded,
      "iconBg": const Color(0xFFE8F8F0),
      "iconColor": const Color(0xFF00C853),
      "isUnread": true,
      "page": const MyCoursesScreen(),
    },
  ];

  // Yesterday's notifications
  final List<Map<String, dynamic>> _yesterdayNotifications = [
    {
      "id": "y1",
      "title": "New Message",
      "time": "Yesterday, 6:45 PM",
      "bodyPart1": "Mohamed has sent you a message regarding your doubt.",
      "highlight": "",
      "bodyPart2": "",
      "highlightColor": const Color(0xFF7C4DFF),
      "icon": Icons.chat_bubble_rounded,
      "iconBg": const Color(0xFFF1EBFB),
      "iconColor": const Color(0xFF7C4DFF),
      "isUnread": false,
      "page": const ChooseStaffScreen(),
    },
    {
      "id": "y2",
      "title": "Special Offer",
      "time": "Yesterday, 3:20 PM",
      "bodyPart1": "Get ",
      "highlight": "30% off",
      "bodyPart2": " on all Premium Courses. Offer valid till 30th May!",
      "highlightColor": const Color(0xFFFF5722),
      "icon": Icons.campaign_rounded,
      "iconBg": const Color(0xFFFFF7E6),
      "iconColor": const Color(0xFFFF9800),
      "isUnread": false,
      "page": const HomeScreen(),
    },
    {
      "id": "y3",
      "title": "Course Recommendation",
      "time": "Yesterday, 11:00 AM",
      "bodyPart1": "We recommend you to try \"",
      "highlight": "Digital Marketing Mastery",
      "bodyPart2": "\" based on your interests.",
      "highlightColor": const Color(0xFFE91E63),
      "icon": Icons.star_outline_rounded,
      "iconBg": const Color(0xFFFFEEF3),
      "iconColor": const Color(0xFFE91E63),
      "isUnread": false,
      "page": const Marketting(),
    },
  ];

  void _markAsRead(Map<String, dynamic> item) {
    setState(() {
      item["isUnread"] = false;
    });

    if (item["page"] != null) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => item["page"]),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFC),
      body: SafeArea(
        child: Column(
          children: [
            // 1. TOP BAR
            _buildTopAppBar(context),

            // Scrollable notifications list
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),

                    // 2. HERO PROMO BANNER
                    _buildHeroBanner(),

                    const SizedBox(height: 20),

                    // 3. TODAY SECTION
                    const Text(
                      "Today",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1E2022),
                        letterSpacing: -0.2,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Today Notification Cards
                    ..._todayNotifications.map(
                      (item) => _buildNotificationCard(item),
                    ),

                    const SizedBox(height: 16),

                    // 4. YESTERDAY SECTION
                    const Text(
                      "Yesterday",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1E2022),
                        letterSpacing: -0.2,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Yesterday Notification Cards
                    ..._yesterdayNotifications.map(
                      (item) => _buildNotificationCard(item),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // 5. BOTTOM NAVIGATION BAR
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  // 1. Top App Bar
  Widget _buildTopAppBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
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
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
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

          // Title and Subtitle Centered
          Expanded(
            child: Column(
              children: const [
                Text(
                  "Notifications",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1E2022),
                    letterSpacing: -0.2,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "Stay updated with your learning journey",
                  style: TextStyle(
                    fontSize: 11.5,
                    color: Color(0xFF8C93A4),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          // Notification Bell with Orange Dot
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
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
                  top: 10,
                  right: 11,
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
        ],
      ),
    );
  }

  // 2. Hero Promo Banner
  Widget _buildHeroBanner() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF5722).withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Image.asset(
          "assets/images/notification_banner_hd.png",
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              "assets/images/student_banner.png",
              fit: BoxFit.cover,
            );
          },
        ),
      ),
    );
  }

  // 3. Notification Card Widget with Red to Grey Dot Interactive Toggle
  Widget _buildNotificationCard(Map<String, dynamic> item) {
    final bool isUnread = item["isUnread"] == true;

    return GestureDetector(
      onTap: () => _markAsRead(item),
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.035),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left Category Icon Container
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: item["iconBg"],
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(item["icon"], color: item["iconColor"], size: 24),
            ),

            const SizedBox(width: 12),

            // Middle Content Column
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Time Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Notification Title
                      Expanded(
                        child: Text(
                          item["title"],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1E2022),
                            letterSpacing: -0.2,
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      // Time Text
                      Text(
                        item["time"],
                        style: const TextStyle(
                          fontSize: 10.5,
                          color: Color(0xFF8C93A4),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  // Subtitle / Body Description with colored highlights
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: RichText(
                          text: TextSpan(
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Color(0xFF6B7280),
                              height: 1.35,
                            ),
                            children: [
                              TextSpan(text: item["bodyPart1"]),
                              if (item["highlight"].toString().isNotEmpty)
                                TextSpan(
                                  text: item["highlight"],
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: item["highlightColor"],
                                  ),
                                ),
                              TextSpan(text: item["bodyPart2"]),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      // Status Dot: Red if Unread, Grey if Read
                      Container(
                        width: 7,
                        height: 7,
                        margin: const EdgeInsets.only(bottom: 2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isUnread
                              ? const Color(0xFFFF5722)
                              : const Color(0xFFA0A5BA),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 4. Bottom Navigation Bar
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
                isSelected: false,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MyCoursesScreen(),
                    ),
                  );
                },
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
