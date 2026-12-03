import 'package:firstproject/educationapp/flutproject.dart';
import 'package:firstproject/educationapp/homescreen.dart';
import 'package:firstproject/educationapp/mycourse.dart';
import 'package:firstproject/educationapp/profile.dart';

import 'package:firstproject/educationapp/video.dart';
import 'package:firstproject/educationapp/video12.dart';
import 'package:firstproject/educationapp/video2.dart';
import 'package:firstproject/educationapp/video3.dart';
import 'package:firstproject/educationapp/video4.dart';
import 'package:firstproject/educationapp/video5.dart';
import 'package:firstproject/educationapp/video6.dart';
import 'package:firstproject/educationapp/video7.dart';
import 'package:firstproject/educationapp/video8.dart';
import 'package:firstproject/educationapp/video9.dart';
import 'package:firstproject/educationapp/video10.dart';
import 'package:firstproject/educationapp/video11.dart';

import 'package:flutter/material.dart';

class LessonScreen extends StatelessWidget {
  const LessonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text("Lessons", style: TextStyle(color: Colors.white)),
      ),

      // BODY
      body: SafeArea(
        child: Column(
          children: [
            // COURSE HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.deepOrange,

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Flutter Development",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "11 Lessons • 3 Hours",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),

            // LESSON LIST
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(15),

                children: [
                  // LESSON 1
                  lessonCard(
                    context,
                    "Lesson 1",
                    "Introduction to Flutter",
                    "12 min",
                    true,
                    const VideoScreen(),
                  ),

                  // LESSON 2
                  lessonCard(
                    context,
                    "Lesson 2",
                    "Flutter Installation",
                    "18 min",
                    true,
                    const Video2(),
                  ),

                  // LESSON 3
                  lessonCard(
                    context,
                    "Lesson 3",
                    "Widgets",
                    "20 min",
                    true,
                    const Video3(),
                  ),

                  // LESSON 4
                  lessonCard(
                    context,
                    "Lesson 4",
                    "Layouts",
                    "25 min",
                    true,
                    const Video4(),
                  ),

                  // LESSON 5
                  lessonCard(
                    context,
                    "Lesson 5",
                    "Navigation",
                    "22 min",
                    true,
                    const Video5(),
                  ),

                  // LESSON 6
                  lessonCard(
                    context,
                    "Lesson 6",
                    "State Management",
                    "30 min",
                    true,
                    const Video6(),
                  ),

                  // LESSON 7
                  lessonCard(
                    context,
                    "Lesson 7",
                    "Firebase",
                    "35 min",
                    true,
                    const Video7(),
                  ),

                  // LESSON 8
                  lessonCard(
                    context,
                    "Lesson 8",
                    "API Integration",
                    "40 min",
                    true,
                    const Video8(),
                  ),

                  // LESSON 9
                  lessonCard(
                    context,
                    "Lesson 9",
                    "Authentication",
                    "30 min",
                    true,
                    const Video9(),
                  ),

                  // LESSON 10
                  lessonCard(
                    context,
                    "Lesson 10",
                    "Project UI",
                    "28 min",
                    true,
                    const Video10(),
                  ),

                  // LESSON 11
                  lessonCard(
                    context,
                    "Lesson 11",
                    "Deployment",
                    "25 min",
                    true,
                    const Video11(),
                  ),

                  // LESSON 12
                  projectCard(
                    context,
                    "Final Project",
                    "Build a Complete Flutter Education App",
                    const Flutproject(),
                  ),
                ],
              ),
            ),
          ],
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
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const MyCoursesScreen()),
            );
          }

          if (index == 2) {
            Navigator.push(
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

// =====================================================
// LESSON CARD
// =====================================================

Widget lessonCard(
  BuildContext context,
  String lesson,
  String title,
  String duration,
  bool unlocked,
  Widget nextScreen,
) {
  return Card(
    margin: const EdgeInsets.only(bottom: 15),

    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),

    child: ListTile(
      // PLAY / LOCK ICON
      leading: CircleAvatar(
        backgroundColor: unlocked ? Colors.deepOrange : Colors.grey.shade400,

        child: Icon(
          unlocked ? Icons.play_arrow : Icons.lock,
          color: Colors.white,
        ),
      ),

      // LESSON NUMBER
      title: Text(lesson, style: const TextStyle(fontWeight: FontWeight.bold)),

      // LESSON TITLE + DURATION
      subtitle: Text("$title\n$duration"),

      // WATCH BUTTON
      trailing: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: unlocked ? Colors.deepOrange : Colors.grey,
        ),

        onPressed: unlocked
            ? () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => nextScreen),
                );
              }
            : null,

        child: Text(
          unlocked ? "Watch" : "Locked",
          style: const TextStyle(color: Colors.white),
        ),
      ),
    ),
  );
}

Widget projectCard(
  BuildContext context,
  String projectName,
  String title,
  Widget nextScreen,
) {
  return Card(
    margin: const EdgeInsets.only(bottom: 15),

    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),

    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.deepOrange,
        child: const Icon(Icons.assignment, color: Colors.white),
      ),

      title: Text(
        projectName,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),

      subtitle: Text(title),

      trailing: SizedBox(
        width: 95,
        height: 36,

        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepOrange,
            padding: EdgeInsets.zero,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),

          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => nextScreen),
            );
          },

          child: const Text(
            "View Project",
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
      ),
    ),
  );
}
