import 'package:firstproject/educationapp/ai.dart';
import 'package:firstproject/educationapp/coursedet.dart';
import 'package:firstproject/educationapp/homescreen.dart';
import 'package:firstproject/educationapp/marketting.dart';
import 'package:firstproject/educationapp/mycourse.dart';
import 'package:firstproject/educationapp/profile.dart';
import 'package:firstproject/educationapp/python.dart';
import 'package:flutter/material.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  int _selectedFilterIndex = 0;
  final List<String> _filters = ["All", "Development", "AI & ML", "Marketing"];

  // Sample wishlisted courses data
  final List<Map<String, dynamic>> _wishlistCourses = [
    {
      "id": "1",
      "title": "Flutter Development",
      "category": "Development",
      "badge": "Flutter",
      "price": "₹999",
      "originalPrice": "₹1999",
      "rating": "4.9",
      "reviews": "2.3k",
      "duration": "3 Months",
      "lessons": "12 Lessons",
      "mentor": "Mohamed",
      "mentorRole": "Flutter Expert",
      "mentorAvatar": "assets/images/mohammed.png",
      "imageUrl":
          "https://i.ytimg.com/vi/yuSapdn_Lr4/maxresdefault.jpg",
      "fallbackAsset": "assets/images/img3.jpeg",
      "page": const CourseDetailsScreen(),
    },
    {
      "id": "2",
      "title": "Python Programming",
      "category": "Development",
      "badge": "Python",
      "price": "₹799",
      "originalPrice": "₹1499",
      "rating": "4.9",
      "reviews": "2.8k",
      "duration": "2 Months",
      "lessons": "6 Lessons",
      "mentor": "Priya Sharma",
      "mentorRole": "Senior Python Trainer",
      "mentorAvatar": "assets/images/priya_sharma.png",
      "imageUrl":
          "https://www.freecodecamp.org/news/content/images/2024/02/learn-python-image.png",
      "fallbackAsset": "assets/images/img2.jpeg",
      "page": const Python(),
    },
    {
      "id": "3",
      "title": "Artificial Intelligence",
      "category": "AI & ML",
      "badge": "AI & ML",
      "price": "₹1499",
      "originalPrice": "₹2499",
      "rating": "5.0",
      "reviews": "4.1k",
      "duration": "4 Months",
      "lessons": "6 Lessons",
      "mentor": "Rahul Kumar",
      "mentorRole": "AI & Machine Learning",
      "mentorAvatar": "assets/images/rahul_kumar.png",
      "imageUrl":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuR1ByCuXy5ely3anyqDneSo4dZaLdc8XWHc0f-wn7yMQ7WF-GBcgD9pCm&s=10",
      "fallbackAsset": "assets/images/img4.jpeg",
      "page": const Ai(),
    },
    {
      "id": "4",
      "title": "Digital Marketing",
      "category": "Marketing",
      "badge": "Marketing",
      "price": "FREE",
      "originalPrice": "₹999",
      "rating": "4.8",
      "reviews": "3.1k",
      "duration": "45 Days",
      "lessons": "6 Lessons",
      "mentor": "John Peter",
      "mentorRole": "Senior Developer in Digital Marketing",
      "mentorAvatar": "assets/images/john_peter.png",
      "imageUrl":
          "https://courses.iid.org.in/public//uploads/media_manager/628.jpg",
      "fallbackAsset": "assets/images/img5.jpeg",
      "page": const Marketting(),
    },
  ];

  List<Map<String, dynamic>> get _filteredCourses {
    if (_selectedFilterIndex == 0) {
      return _wishlistCourses;
    }
    final filter = _filters[_selectedFilterIndex];
    return _wishlistCourses
        .where((c) => c["category"] == filter)
        .toList();
  }

  void _removeItem(int index, Map<String, dynamic> item) {
    setState(() {
      _wishlistCourses.remove(item);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${item['title']} removed from wishlist"),
        action: SnackBarAction(
          label: "UNDO",
          textColor: const Color(0xFFFF5722),
          onPressed: () {
            setState(() {
              _wishlistCourses.insert(index, item);
            });
          },
        ),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final courses = _filteredCourses;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF5722),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "My Wishlist",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
        actions: [
          if (_wishlistCourses.isNotEmpty)
            IconButton(
              tooltip: "Clear All",
              icon: const Icon(Icons.delete_sweep_outlined, color: Colors.white),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    title: const Text("Clear Wishlist"),
                    content: const Text(
                      "Are you sure you want to remove all items from your wishlist?",
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text("Cancel"),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF5722),
                        ),
                        onPressed: () {
                          setState(() {
                            _wishlistCourses.clear();
                          });
                          Navigator.pop(ctx);
                        },
                        child: const Text(
                          "Clear All",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [
            // Top Bar with Count & Filter Chips
            Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
              color: Colors.white,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "${_wishlistCourses.length} Courses Saved",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF1E2022),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF0EB),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.favorite,
                              size: 14,
                              color: Color(0xFFFF5722),
                            ),
                            SizedBox(width: 4),
                            Text(
                              "Wishlist",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFFF5722),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Filter Chips Row
                  SizedBox(
                    height: 36,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: _filters.length,
                      itemBuilder: (context, index) {
                        final isSelected = _selectedFilterIndex == index;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedFilterIndex = index;
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? const Color(0xFFFF5722)
                                  : const Color(0xFFF0F1F5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: Text(
                                _filters[index],
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: isSelected
                                      ? Colors.white
                                      : const Color(0xFF5A6072),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // Main Content: List of Wishlist Cards or Empty State
            Expanded(
              child: courses.isEmpty
                  ? _buildEmptyState()
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 16,
                      ),
                      itemCount: courses.length,
                      itemBuilder: (context, index) {
                        final course = courses[index];
                        return _buildWishlistCard(index, course);
                      },
                    ),
            ),
          ],
        ),
      ),

      // Bottom Navigation Bar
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
                  isSelected: false,
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                    );
                  },
                ),
                _buildNavItem(
                  icon: Icons.bookmark_outline_rounded,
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
                _buildNavItem(
                  icon: Icons.favorite_rounded,
                  isSelected: true,
                  onTap: () {},
                ),
                _buildNavItem(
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
      ),
    );
  }

  Widget _buildNavItem({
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
          size: 27,
          color: isSelected ? const Color(0xFFFF5722) : const Color(0xFFA0A5BA),
        ),
      ),
    );
  }

  Widget _buildWishlistCard(int index, Map<String, dynamic> course) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left: Course Image with Category Badge
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox(
                width: 110,
                height: 115,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.network(
                      course["imageUrl"],
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Image.asset(
                          course["fallbackAsset"],
                          fit: BoxFit.cover,
                          errorBuilder: (c, e, s) => Container(
                            color: const Color(0xFFFFF0EB),
                            child: const Icon(
                              Icons.image,
                              color: Color(0xFFFF5722),
                            ),
                          ),
                        );
                      },
                    ),
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          course["badge"],
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Right: Content Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Delete Button Row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          course["title"],
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E2022),
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () => _removeItem(index, course),
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: const BoxDecoration(
                            color: Color(0xFFFFEBEE),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.favorite,
                            size: 18,
                            color: Colors.redAccent,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // Rating & Duration
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 15,
                        color: Color(0xFFFFB800),
                      ),
                      const SizedBox(width: 2),
                      Text(
                        "${course['rating']} (${course['reviews']})",
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF5A6072),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "•  ${course['duration']}",
                        style: const TextStyle(
                          fontSize: 11,
                          color: Color(0xFF8C93A4),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  // Price & View Course Button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            course["price"],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFFFF5722),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            course["originalPrice"],
                            style: const TextStyle(
                              fontSize: 12,
                              color: Color(0xFFA0A5BA),
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF5722),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          elevation: 0,
                        ),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => course["page"],
                            ),
                          );
                        },
                        child: const Text(
                          "Enroll Now",
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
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

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: const BoxDecoration(
                color: Color(0xFFFFF0EB),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.favorite_border_rounded,
                size: 50,
                color: Color(0xFFFF5722),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Your Wishlist is Empty",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF1E2022),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Explore our top courses and save your favorites to learn later!",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFF8C93A4),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF5722),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                );
              },
              child: const Text(
                "Explore Courses",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
