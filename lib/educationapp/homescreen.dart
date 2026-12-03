import 'package:firstproject/educationapp/ai.dart';
import 'package:firstproject/educationapp/coursedet.dart';
import 'package:firstproject/educationapp/marketting.dart';
import 'package:firstproject/educationapp/mycourse.dart';
import 'package:firstproject/educationapp/notificationpage.dart';
import 'package:firstproject/educationapp/profile.dart';
import 'package:firstproject/educationapp/python.dart';
import 'package:firstproject/educationapp/staffs.dart';
import 'package:firstproject/educationapp/wishlist.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final TextEditingController _searchController = TextEditingController();
  final Set<String> _favoriteCourses = {'flutter_dev'};

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleFavorite(String id) {
    setState(() {
      if (_favoriteCourses.contains(id)) {
        _favoriteCourses.remove(id);
      } else {
        _favoriteCourses.add(id);
      }
    });
  }

  void _showAllCategoriesSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      backgroundColor: Colors.white,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "All Categories",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E2022),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close_rounded),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _categoryItem(
                    icon: Icons.phone_android_rounded,
                    label: "Flutter",
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const CourseDetailsScreen(),
                        ),
                      );
                    },
                  ),
                  _categoryItem(
                    icon: Icons.terminal_rounded,
                    label: "Python",
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Python()),
                      );
                    },
                  ),
                  _categoryItem(
                    icon: Icons.campaign_rounded,
                    label: "Marketing",
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Marketting(),
                        ),
                      );
                    },
                  ),
                  _categoryItem(
                    icon: Icons.smart_toy_outlined,
                    label: "AI & ML",
                    onTap: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const Ai()),
                      );
                    },
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _categoryItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: Color(0xFFFFF0EB),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: const Color(0xFFFF5722), size: 26),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: Color(0xFF4A4A4A),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFC),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. TOP ORANGE HEADER WITH SEARCH
              _buildOrangeHeader(context),

              const SizedBox(height: 24),

              // 2. CATEGORY SECTION
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Text(
                  "Category",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1E2022),
                    letterSpacing: -0.3,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // 5 Category circular buttons
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _categoryItem(
                      icon: Icons.phone_android_rounded,
                      label: "Flutter",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CourseDetailsScreen(),
                          ),
                        );
                      },
                    ),
                    _categoryItem(
                      icon: Icons.terminal_rounded,
                      label: "Python",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Python(),
                          ),
                        );
                      },
                    ),
                    _categoryItem(
                      icon: Icons.campaign_rounded,
                      label: "Marketing",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Marketting(),
                          ),
                        );
                      },
                    ),
                    _categoryItem(
                      icon: Icons.smart_toy_outlined,
                      label: "AI",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const Ai()),
                        );
                      },
                    ),
                    _categoryItem(
                      icon: Icons.grid_view_rounded,
                      label: "More",
                      onTap: () => _showAllCategoriesSheet(context),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // 3. FEATURED CLASS SECTION
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Featured Class",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1E2022),
                        letterSpacing: -0.3,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MyCoursesScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "See all",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFFF5722),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Featured Horizontal Cards List
              SizedBox(
                height: 275,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  children: [
                    // Card 1: Flutter Development
                    _buildFeaturedCard(
                      id: "flutter_dev",
                      imageUrl:
                          "https://i.ytimg.com/vi/yuSapdn_Lr4/maxresdefault.jpg",
                      fallbackAsset: "assets/images/img3.jpeg",
                      category: "Flutter",
                      title: "Flutter Development",
                      duration: "3 Months",
                      rating: "4.9/5",
                      price: "₹999",
                      mentorName: "Mohamed",
                      mentorRole: "Flutter Expert",
                      mentorAvatarAsset: "assets/images/mohammed.png",
                      mentorAvatarUrl:
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTN4i_EqaiAGjpKDLia278_19k_47KV6j4-kb9bmGhGyfcowU9jUIlD1uuJ&s=10",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CourseDetailsScreen(),
                          ),
                        );
                      },
                    ),

                    // Card 2: Python Programming
                    _buildFeaturedCard(
                      id: "python_prog",
                      imageUrl:
                          "https://www.freecodecamp.org/news/content/images/2024/02/learn-python-image.png",
                      fallbackAsset: "assets/images/img2.jpeg",
                      category: "Python",
                      title: "Python Programming",
                      duration: "2 Months",
                      rating: "4.9/5",
                      price: "₹799",
                      mentorName: "Priya Sharma",
                      mentorRole: "Senior Python Trainer",
                      mentorAvatarAsset: "assets/images/priya_sharma.png",
                      mentorAvatarUrl:
                          "https://static.vecteezy.com/system/resources/thumbnails/038/962/461/small/ai-generated-caucasian-successful-confident-young-businesswoman-ceo-boss-bank-employee-worker-manager-with-arms-crossed-in-formal-wear-isolated-in-white-background-photo.jpg",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Python(),
                          ),
                        );
                      },
                    ),

                    // Card 3: Artificial Intelligence
                    _buildFeaturedCard(
                      id: "ai_course",
                      imageUrl:
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuR1ByCuXy5ely3anyqDneSo4dZaLdc8XWHc0f-wn7yMQ7WF-GBcgD9pCm&s=10",
                      fallbackAsset: "assets/images/img4.jpeg",
                      category: "AI & ML",
                      title: "Artificial Intelligence",
                      duration: "4 Months",
                      rating: "5.0/5",
                      price: "₹1499",
                      mentorName: "Rahul Kumar",
                      mentorRole: "AI & Machine Learning",
                      mentorAvatarAsset: "assets/images/rahul_kumar.png",
                      mentorAvatarUrl:
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRnDZycO9_KBvRGLJIoPgyDWlqpaprVYjUaTGgoSLfP5Q&s=10",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const Ai()),
                        );
                      },
                    ),

                    // Card 4: Digital Marketing
                    _buildFeaturedCard(
                      id: "digital_marketing",
                      imageUrl:
                          "https://courses.iid.org.in/public//uploads/media_manager/628.jpg",
                      fallbackAsset: "assets/images/img5.jpeg",
                      category: "Marketing",
                      title: "Digital Marketing",
                      duration: "45 Days",
                      rating: "4.8/5",
                      price: "FREE",
                      mentorName: "John Peter",
                      mentorRole: "Senior Developer in Digital Marketing",
                      mentorAvatarAsset: "assets/images/john_peter.png",
                      mentorAvatarUrl:
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWWUljKnfxFA4PhdKa0fJA7Rq3473XvAo8JxxX3wVqfA&s=10",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Marketting(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // 4. TOP MENTOR SECTION
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Top Mentor",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1E2022),
                        letterSpacing: -0.3,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ChooseStaffScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "See all",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFFF5722),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Mentors Horizontal List
              SizedBox(
                height: 135,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  children: [
                    _buildMentorItem(
                      name: "Mohamed",
                      role: "Flutter Expert",
                      avatarAsset: "assets/images/mohammed.png",
                      fallbackUrl:
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTN4i_EqaiAGjpKDLia278_19k_47KV6j4-kb9bmGhGyfcowU9jUIlD1uuJ&s=10",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ChooseStaffScreen(),
                          ),
                        );
                      },
                    ),
                    _buildMentorItem(
                      name: "Priya Sharma",
                      role: "Python Trainer",
                      avatarAsset: "assets/images/priya_sharma.png",
                      fallbackUrl:
                          "https://static.vecteezy.com/system/resources/thumbnails/038/962/461/small/ai-generated-caucasian-successful-confident-young-businesswoman-ceo-boss-bank-employee-worker-manager-with-arms-crossed-in-formal-wear-isolated-in-white-background-photo.jpg",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ChooseStaffScreen(),
                          ),
                        );
                      },
                    ),
                    _buildMentorItem(
                      name: "Rahul Kumar",
                      role: "AI & ML",
                      avatarAsset: "assets/images/rahul_kumar.png",
                      fallbackUrl:
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRnDZycO9_KBvRGLJIoPgyDWlqpaprVYjUaTGgoSLfP5Q&s=10",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ChooseStaffScreen(),
                          ),
                        );
                      },
                    ),
                    _buildMentorItem(
                      name: "John Peter",
                      role: "Marketing",
                      avatarAsset: "assets/images/john_peter.png",
                      fallbackUrl:
                          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRWWUljKnfxFA4PhdKa0fJA7Rq3473XvAo8JxxX3wVqfA&s=10",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ChooseStaffScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),

      // 5. BOTTOM NAVIGATION BAR
      bottomNavigationBar: Container(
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
                _buildNavItem(
                  icon: Icons.home_rounded,
                  index: 0,
                  onTap: () {
                    setState(() => _currentIndex = 0);
                  },
                ),
                _buildNavItem(
                  icon: Icons.menu_book_rounded,
                  index: 1,
                  onTap: () {
                    setState(() => _currentIndex = 1);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MyCoursesScreen(),
                      ),
                    );
                  },
                ),
                _buildNavItem(
                  icon: Icons.favorite_border_rounded,
                  index: 2,
                  onTap: () {
                    setState(() => _currentIndex = 2);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const WishlistScreen(),
                      ),
                    );
                  },
                ),
                _buildNavItem(
                  icon: Icons.person_outline_rounded,
                  index: 3,
                  onTap: () {
                    setState(() => _currentIndex = 3);
                    Navigator.push(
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
      ),
    );
  }

  // Bottom Navigation Bar Item
  Widget _buildNavItem({
    required IconData icon,
    required int index,
    required VoidCallback onTap,
  }) {
    final isSelected = _currentIndex == index;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Icon(
          icon,
          size: 27,
          color: isSelected ? const Color(0xFFFF5722) : const Color(0xFFA0A5BA),
        ),
      ),
    );
  }

  // Top Orange Header Widget with wave decoration
  Widget _buildOrangeHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFFFF5722), Color(0xFFF15122)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
      ),
      child: Stack(
        children: [
          // Background abstract wave curves
          Positioned.fill(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
              child: CustomPaint(painter: _HeaderWavePainter()),
            ),
          ),

          // Content inside orange container
          Padding(
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 8,
              20,
              22,
            ),
            child: Column(
              children: [
                // Top Row: Avatar + Greeting + Notification Bell
                Row(
                  children: [
                    // Profile Avatar
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProfileScreen(),
                          ),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.all(2),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.6),
                            width: 2,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 24,
                          backgroundColor: Colors.white24,
                          backgroundImage: const AssetImage(
                            "assets/images/prof.png",
                          ),
                          onBackgroundImageError: (e, s) {},
                        ),
                      ),
                    ),

                    const SizedBox(width: 14),

                    // Greeting and User Name
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hi, Good Morning",
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.85),
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              letterSpacing: 0.2,
                            ),
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            "Fathima Rinosa",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.2,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // White Rounded Notification Bell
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
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.08),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.notifications_none_rounded,
                          color: Color(0xFF2D3142),
                          size: 23,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                // Search Bar
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.06),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const SizedBox(width: 16),
                      const Icon(
                        Icons.search_rounded,
                        color: Color(0xFFA0A5BA),
                        size: 22,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _searchController,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF1E2022),
                          ),
                          decoration: const InputDecoration(
                            hintText: "Search Class, Category, etc.",
                            hintStyle: TextStyle(
                              color: Color(0xFFA0A5BA),
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                            border: InputBorder.none,
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Featured Class Card Widget
  Widget _buildFeaturedCard({
    required String id,
    required String imageUrl,
    required String fallbackAsset,
    required String category,
    required String title,
    required String duration,
    required String rating,
    required String price,
    required String mentorName,
    required String mentorRole,
    required String mentorAvatarAsset,
    String mentorAvatarUrl = "",
    required VoidCallback onTap,
  }) {
    final isFav = _favoriteCourses.contains(id);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 225,
        margin: const EdgeInsets.only(right: 16),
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
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image Thumbnail with Heart Icon and Price Pill
              ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: SizedBox(
                  height: 125,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Thumbnail Image
                      Image.network(
                        imageUrl,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Image.asset(
                            fallbackAsset,
                            fit: BoxFit.cover,
                            errorBuilder: (c, e, s) => Container(
                              color: const Color(0xFFFFF0EC),
                              child: const Icon(
                                Icons.image,
                                color: Color(0xFFFF5722),
                              ),
                            ),
                          );
                        },
                      ),

                      // Heart / Favorite button on top-left
                      Positioned(
                        top: 8,
                        left: 8,
                        child: GestureDetector(
                          onTap: () => _toggleFavorite(id),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.25),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isFav
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              color: isFav ? Colors.redAccent : Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ),

                      // Price Badge on bottom-right
                      Positioned(
                        bottom: 8,
                        right: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.08),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Text(
                            price,
                            style: const TextStyle(
                              color: Color(0xFFFF5722),
                              fontWeight: FontWeight.w800,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // Category tag
              Text(
                category,
                style: const TextStyle(
                  color: Color(0xFFFF5722),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),

              const SizedBox(height: 4),

              // Title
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

              const SizedBox(height: 6),

              // Duration & Rating Row
              Row(
                children: [
                  const Icon(
                    Icons.access_time_rounded,
                    size: 14,
                    color: Color(0xFFA0A5BA),
                  ),
                  const SizedBox(width: 4),
                  Text(
                    duration,
                    style: const TextStyle(
                      fontSize: 11,
                      color: Color(0xFF8C93A4),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.star_rounded,
                    size: 16,
                    color: Color(0xFFFFB800),
                  ),
                  const SizedBox(width: 2),
                  Text(
                    rating,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF2D3142),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Instructor Row
              Row(
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFFFFF0EC),
                    ),
                    child: ClipOval(
                      child: mentorAvatarUrl.isNotEmpty
                          ? Image.network(
                              mentorAvatarUrl,
                              fit: BoxFit.cover,
                              alignment: const Alignment(0, -0.35),
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  mentorAvatarAsset,
                                  fit: BoxFit.cover,
                                  alignment: const Alignment(0, -0.35),
                                  errorBuilder: (c, e, s) => const Icon(
                                    Icons.person,
                                    size: 16,
                                    color: Color(0xFFFF5722),
                                  ),
                                );
                              },
                            )
                          : Image.asset(
                              mentorAvatarAsset,
                              fit: BoxFit.cover,
                              alignment: const Alignment(0, -0.35),
                              errorBuilder: (c, e, s) => const Icon(
                                Icons.person,
                                size: 16,
                                color: Color(0xFFFF5722),
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          mentorName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E2022),
                          ),
                        ),
                        Text(
                          mentorRole,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 10,
                            color: Color(0xFFA0A5BA),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Top Mentor Item Widget
  Widget _buildMentorItem({
    required String name,
    required String role,
    required String avatarAsset,
    required String fallbackUrl,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 90,
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            // Mentor Avatar with Orange Verified Badge
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 60,
                  height: 60,
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFFFE0D6),
                      width: 1.5,
                    ),
                  ),
                  child: ClipOval(
                    child: fallbackUrl.isNotEmpty
                        ? Image.network(
                            fallbackUrl,
                            fit: BoxFit.cover,
                            alignment: const Alignment(0, -0.35),
                            errorBuilder: (context, error, stackTrace) {
                              return Image.asset(
                                avatarAsset,
                                fit: BoxFit.cover,
                                alignment: const Alignment(0, -0.35),
                                errorBuilder: (c, e, s) => Container(
                                  color: const Color(0xFFFFF0EC),
                                  child: const Icon(
                                    Icons.person,
                                    color: Color(0xFFFF5722),
                                    size: 28,
                                  ),
                                ),
                              );
                            },
                          )
                        : Image.asset(
                            avatarAsset,
                            fit: BoxFit.cover,
                            alignment: const Alignment(0, -0.35),
                            errorBuilder: (c, e, s) => Container(
                              color: const Color(0xFFFFF0EC),
                              child: const Icon(
                                Icons.person,
                                color: Color(0xFFFF5722),
                                size: 28,
                              ),
                            ),
                          ),
                  ),
                ),

                // Orange verified badge
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    padding: const EdgeInsets.all(2.5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF5722),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1.5),
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 9,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Mentor Name
            Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1E2022),
              ),
            ),

            const SizedBox(height: 2),

            // Mentor Role
            Text(
              role,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 10.5,
                color: Color(0xFF8C93A4),
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Painter for subtle abstract wave lines in the orange header
class _HeaderWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.07)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final path1 = Path();
    path1.moveTo(0, size.height * 0.35);
    path1.cubicTo(
      size.width * 0.35,
      size.height * 0.15,
      size.width * 0.65,
      size.height * 0.55,
      size.width,
      size.height * 0.25,
    );
    canvas.drawPath(path1, paint);

    final path2 = Path();
    path2.moveTo(0, size.height * 0.6);
    path2.cubicTo(
      size.width * 0.3,
      size.height * 0.4,
      size.width * 0.7,
      size.height * 0.8,
      size.width,
      size.height * 0.5,
    );
    canvas.drawPath(path2, paint);

    final path3 = Path();
    path3.moveTo(0, size.height * 0.85);
    path3.cubicTo(
      size.width * 0.4,
      size.height * 0.65,
      size.width * 0.6,
      size.height * 0.95,
      size.width,
      size.height * 0.75,
    );
    canvas.drawPath(path3, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
