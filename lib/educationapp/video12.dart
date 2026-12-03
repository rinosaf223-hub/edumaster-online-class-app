import 'package:firstproject/educationapp/homescreen.dart';
import 'package:firstproject/educationapp/mycourse.dart';
import 'package:firstproject/educationapp/profile.dart';
import 'package:firstproject/educationapp/quiz12.dart';
import 'package:firstproject/educationapp/quizz.dart';
import 'package:flutter/material.dart';

class Video12 extends StatelessWidget {
  const Video12({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        title: const Text(
          "Video Lesson",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepOrange,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // VIDEO AREA
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.play_circle_fill,
                      color: Colors.white,
                      size: 80,
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // TITLE
                const Text(
                  "Lesson 12 - Final Project",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                // DURATION
                const Text(
                  "Duration : 45 Minutes",
                  style: TextStyle(color: Colors.grey, fontSize: 17),
                ),

                const SizedBox(height: 20),

                // DESCRIPTION
                const Text(
                  "In this final project, you will use everything "
                  "you learned in the Flutter course to create a "
                  "complete mobile application. You will work with "
                  "widgets, layouts, navigation, state management, "
                  "API integration and Firebase.",
                  style: TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 20),

                // TOPICS
                const Text(
                  "What you will build",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                const Text(
                  "• Complete Flutter application\n"
                  "• Multiple screens\n"
                  "• Navigation\n"
                  "• User interface\n"
                  "• API integration\n"
                  "• Firebase integration",
                  style: TextStyle(fontSize: 16, height: 1.6),
                ),

                const SizedBox(height: 25),

                // QUIZ BUTTON
                Center(
                  child: SizedBox(
                    width: 200,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepOrange,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Quiz12(),
                          ),
                        );
                      },
                      child: const Text(
                        "Start Quiz",
                        style: TextStyle(color: Colors.white, fontSize: 18),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,

        selectedItemColor: Colors.deepOrange,
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const HomeScreen()),
            );
          }

          if (index == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const MyCoursesScreen()),
            );
          }

          if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "My Courses",
          ),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
