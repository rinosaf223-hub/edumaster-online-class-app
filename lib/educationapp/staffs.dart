import 'package:firstproject/educationapp/homescreen.dart';
import 'package:firstproject/educationapp/marklesson.dart';
import 'package:firstproject/educationapp/mycourse.dart';
import 'package:firstproject/educationapp/notificationpage.dart';
import 'package:firstproject/educationapp/paymai.dart';
import 'package:firstproject/educationapp/payment.dart';
import 'package:firstproject/educationapp/paympy.dart';
import 'package:firstproject/educationapp/profile.dart';
import 'package:firstproject/educationapp/wishlist.dart';
import 'package:flutter/material.dart';

class ChooseStaffScreen extends StatefulWidget {
  const ChooseStaffScreen({super.key});

  @override
  State<ChooseStaffScreen> createState() => _ChooseStaffScreenState();
}

class _ChooseStaffScreenState extends State<ChooseStaffScreen> {
  int _selectedFilterIndex = 0;

  final List<String> _filters = [
    "All Staff",
    "Flutter",
    "Python",
    "AI / ML",
    "Marketing",
  ];

  final List<Map<String, dynamic>> _staffList = [
    {
      "id": "1",
      "name": "Mohamed",
      "role": "Flutter Expert",
      "category": "Flutter",
      "rating": "4.8",
      "reviews": "120+ Reviews",
      "exp": "5+ Years Experience",
      "badge": "flutter",
      "imageUrl":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTN4i_EqaiAGjpKDLia278_19k_47KV6j4-kb9bmGhGyfcowU9jUIlD1uuJ&s=10",
      "avatarAsset": "assets/images/mohammed.png",
      "page": const PaymentScreen(),
    },
    {
      "id": "2",
      "name": "Priya Sharma",
      "role": "Senior Python Trainer",
      "category": "Python",
      "rating": "4.9",
      "reviews": "150+ Reviews",
      "exp": "7+ Years Experience",
      "badge": "python",
      "imageUrl":
          "https://static.vecteezy.com/system/resources/thumbnails/038/962/461/small/ai-generated-caucasian-successful-confident-young-businesswoman-ceo-boss-bank-employee-worker-manager-with-arms-crossed-in-formal-wear-isolated-in-white-background-photo.jpg",
      "avatarAsset": "assets/images/priya_sharma.png",
      "page": const Paympy(),
    },
    {
      "id": "3",
      "name": "Rahul Kumar",
      "role": "AI & Machine Learning",
      "category": "AI / ML",
      "rating": "4.7",
      "reviews": "98+ Reviews",
      "exp": "8+ Years Experience",
      "badge": "ai",
      "imageUrl":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRnDZycO9_KBvRGLJIoPgyDWlqpaprVYjUaTGgoSLfP5Q&s=10",
      "avatarAsset": "assets/images/rahul_kumar.png",
      "page": const Paymai(),
    },
    {
      "id": "4",
      "name": "John Peter",
      "role": "Senior Developer in Digital Marketing",
      "category": "Marketing",
      "rating": "4.8",
      "reviews": "110+ Reviews",
      "exp": "6+ Years Experience",
      "badge": "marketing",
      "imageUrl":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWWUljKnfxFA4PhdKa0fJA7Rq3473XvAo8JxxX3wVqfA&s=10",
      "avatarAsset": "assets/images/john_peter.png",
      "page": const Marklesson(),
    },
  ];

  List<Map<String, dynamic>> get _filteredStaff {
    if (_selectedFilterIndex == 0) {
      return _staffList;
    }
    final selectedCategory = _filters[_selectedFilterIndex];
    return _staffList
        .where((staff) => staff["category"] == selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFC),
      body: SafeArea(
        child: Column(
          children: [
            // 1. TOP APP BAR
            _buildTopAppBar(context),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),

                    // 2. HERO PROMO BANNER
                    _buildHeroBanner(),

                    const SizedBox(height: 18),

                    // 3. CATEGORY / FILTER CHIPS
                    _buildFilterChips(),

                    const SizedBox(height: 16),

                    // 4. STAFF LIST CARDS
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        children: _filteredStaff.map((staff) {
                          return _buildStaffCard(context, staff);
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // 5. VERIFIED TRAINERS TRUST FOOTER BANNER
                    _buildTrustBanner(),

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // 6. BOTTOM NAVIGATION BAR
      bottomNavigationBar: _buildBottomNavigationBar(context),
    );
  }

  // 1. Top Custom App Bar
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
                  "Choose Your Staff",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1E2022),
                    letterSpacing: -0.2,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "Learn from the best. Select your mentor",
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
          ),
        ],
      ),
    );
  }

  // 2. Hero Promo Banner
  Widget _buildHeroBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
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

  // 3. Category / Filter Chips
  Widget _buildFilterChips() {
    return SizedBox(
      height: 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final isSelected = _selectedFilterIndex == index;
          final title = _filters[index];

          IconData icon;
          switch (index) {
            case 0:
              icon = Icons.group_rounded;
              break;
            case 1:
              icon = Icons.flutter_dash;
              break;
            case 2:
              icon = Icons.code_rounded;
              break;
            case 3:
              icon = Icons.smart_toy_outlined;
              break;
            case 4:
              icon = Icons.campaign_rounded;
              break;
            default:
              icon = Icons.star_rounded;
          }

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedFilterIndex = index;
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFFF5722) : Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFFFF5722)
                      : const Color(0xFFEBEBEB),
                  width: 1,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: const Color(
                            0xFFFF5722,
                          ).withValues(alpha: 0.28),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                children: [
                  Icon(
                    icon,
                    size: 15,
                    color: isSelected
                        ? Colors.white
                        : _getFilterIconColor(index),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: isSelected
                          ? FontWeight.w700
                          : FontWeight.w600,
                      color: isSelected
                          ? Colors.white
                          : const Color(0xFF4A4A4A),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Color _getFilterIconColor(int index) {
    switch (index) {
      case 0:
        return const Color(0xFFFF5722);
      case 1:
        return const Color(0xFF02569B);
      case 2:
        return const Color(0xFF3776AB);
      case 3:
        return const Color(0xFF7C4DFF);
      case 4:
        return const Color(0xFFFF9800);
      default:
        return const Color(0xFFFF5722);
    }
  }

  // 4. Staff Card Widget
  Widget _buildStaffCard(BuildContext context, Map<String, dynamic> staff) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => staff["page"]),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Mentor Avatar with Subject Badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEFE9),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Image.network(
                      staff["imageUrl"],
                      fit: BoxFit.cover,
                      alignment: const Alignment(0, -0.35),
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          staff["avatarAsset"],
                          fit: BoxFit.cover,
                          alignment: const Alignment(0, -0.35),
                          errorBuilder: (c, e, s) => Container(
                            color: const Color(0xFFFFEFE9),
                            child: const Icon(
                              Icons.person,
                              color: Color(0xFFFF5722),
                              size: 34,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Small Subject Circular Badge on bottom right
                Positioned(
                  bottom: -2,
                  right: -2,
                  child: _buildSubjectBadge(staff["badge"]),
                ),
              ],
            ),

            const SizedBox(width: 12),

            // Center Information
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Mentor Name
                  Text(
                    staff["name"],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF1E2022),
                      letterSpacing: -0.2,
                    ),
                  ),

                  const SizedBox(height: 2),

                  // Role in Orange
                  Text(
                    staff["role"],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFFFF5722),
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Rating & Reviews Row
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 14,
                        color: Color(0xFFFFB800),
                      ),
                      const SizedBox(width: 2),
                      Text(
                        staff["rating"],
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF2D3142),
                        ),
                      ),
                      Text(
                        " | ${staff['reviews']}",
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF8C93A4),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 3),

                  // Experience Row
                  Row(
                    children: [
                      const Icon(
                        Icons.business_center_outlined,
                        size: 12,
                        color: Color(0xFFA0A5BA),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          staff["exp"],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10.5,
                            color: Color(0xFF8C93A4),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            // Right Action: Compact "Choose" Button
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF5722), Color(0xFFF15122)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF5722).withValues(alpha: 0.25),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Text(
                "Choose",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Small circular badge on bottom right of mentor photo
  Widget _buildSubjectBadge(String badge) {
    switch (badge) {
      case "flutter":
        return Container(
          width: 22,
          height: 22,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: const Color(0xFFFF5722),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 1.5),
          ),
          child: const Icon(Icons.flutter_dash, color: Colors.white, size: 12),
        );
      case "python":
        return Container(
          width: 22,
          height: 22,
          padding: const EdgeInsets.all(2.5),
          decoration: BoxDecoration(
            color: const Color(0xFFFF5722),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 1.5),
          ),
          child: const Icon(Icons.code_rounded, color: Colors.white, size: 13),
        );
      case "ai":
        return Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: const Color(0xFFFF5722),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 1.5),
          ),
          alignment: Alignment.center,
          child: const Text(
            "AI",
            style: TextStyle(
              color: Colors.white,
              fontSize: 9,
              fontWeight: FontWeight.w900,
            ),
          ),
        );
      case "marketing":
        return Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: const Color(0xFFFF5722),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 1.5),
          ),
          child: const Icon(
            Icons.campaign_rounded,
            color: Colors.white,
            size: 13,
          ),
        );
      default:
        return const SizedBox.shrink();
    }
  }

  // 5. Verified Trainers Trust Footer Banner
  Widget _buildTrustBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF2EC),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Orange Shield Icon
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: const Color(0xFFFF5722),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.check_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),

          const SizedBox(width: 10),

          // Trust Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "All our trainers are verified professionals",
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1E2022),
                  ),
                ),
                SizedBox(height: 1),
                Text(
                  "with real-world industry experience.",
                  style: TextStyle(
                    fontSize: 10.5,
                    color: Color(0xFF7A7D85),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Overlapping Avatars + 50+ Experts Pill
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 60,
                height: 28,
                child: Stack(
                  children: [
                    Positioned(
                      left: 0,
                      child: _buildMiniAvatar(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTN4i_EqaiAGjpKDLia278_19k_47KV6j4-kb9bmGhGyfcowU9jUIlD1uuJ&s=10",
                        "assets/images/mohammed.png",
                      ),
                    ),
                    Positioned(
                      left: 16,
                      child: _buildMiniAvatar(
                        "https://static.vecteezy.com/system/resources/thumbnails/038/962/461/small/ai-generated-caucasian-successful-confident-young-businesswoman-ceo-boss-bank-employee-worker-manager-with-arms-crossed-in-formal-wear-isolated-in-white-background-photo.jpg",
                        "assets/images/priya_sharma.png",
                      ),
                    ),
                    Positioned(
                      left: 32,
                      child: _buildMiniAvatar(
                        "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRnDZycO9_KBvRGLJIoPgyDWlqpaprVYjUaTGgoSLfP5Q&s=10",
                        "assets/images/rahul_kumar.png",
                      ),
                    ),
                  ],
                ),
              ),

              // 50+ Experts Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF5722),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "50+\nExperts",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 8.5,
                    fontWeight: FontWeight.w800,
                    height: 1.1,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMiniAvatar(String url, String asset) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 1.5),
        color: const Color(0xFFFFEFE9),
      ),
      child: ClipOval(
        child: Image.network(
          url,
          fit: BoxFit.cover,
          alignment: const Alignment(0, -0.35),
          errorBuilder: (c, e, s) => Image.asset(
            asset,
            fit: BoxFit.cover,
            alignment: const Alignment(0, -0.35),
            errorBuilder: (ctx, err, st) =>
                const Icon(Icons.person, size: 14, color: Color(0xFFFF5722)),
          ),
        ),
      ),
    );
  }

  // 6. Bottom Navigation Bar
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
