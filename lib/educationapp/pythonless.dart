import 'package:firstproject/educationapp/homescreen.dart';
import 'package:firstproject/educationapp/mycourse.dart';
import 'package:firstproject/educationapp/profile.dart';
import 'package:firstproject/educationapp/pythproject.dart';

import 'package:firstproject/educationapp/pyvid1.dart';
import 'package:firstproject/educationapp/pyvid2.dart';
import 'package:firstproject/educationapp/pyvid3.dart';
import 'package:firstproject/educationapp/pyvid4.dart';
import 'package:firstproject/educationapp/pyvid5.dart';
import 'package:firstproject/educationapp/pyvid6.dart';

import 'package:flutter/material.dart';

class Pythonless extends StatelessWidget {
  const Pythonless({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text("Lessons", style: TextStyle(color: Colors.white)),
      ),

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
                    "Python Programming",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "6 Lessons • 2 Hours",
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
                    "Introduction to Python",
                    "12 min",
                    true,
                    const Pyvid1(),
                  ),

                  // LESSON 2
                  lessonCard(
                    context,
                    "Lesson 2",
                    "Python Installation",
                    "18 min",
                    true,
                    const Pyvid2(),
                  ),

                  // LESSON 3
                  lessonCard(
                    context,
                    "Lesson 3",
                    "Variables",
                    "20 min",
                    true,
                    const Pyvid3(),
                  ),

                  // LESSON 4
                  lessonCard(
                    context,
                    "Lesson 4",
                    "Loops",
                    "25 min",
                    true,
                    const Pyvid4(),
                  ),

                  // LESSON 5
                  lessonCard(
                    context,
                    "Lesson 5",
                    "Functions",
                    "22 min",
                    true,
                    const Pyvid5(),
                  ),

                  // LESSON 6
                  lessonCard(
                    context,
                    "Lesson 6",
                    "OOPs",
                    "30 min",
                    true,
                    const Pyvid6(),
                  ),

                  // PYTHON PROJECT
                  projectCard(
                    context,
                    "Python Final Project",
                    "Build Your Own Python Application",
                    const Pythproject(),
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
      leading: CircleAvatar(
        backgroundColor: unlocked ? Colors.deepOrange : Colors.grey.shade400,

        child: Icon(
          unlocked ? Icons.play_arrow : Icons.lock,
          color: Colors.white,
        ),
      ),

      title: Text(lesson, style: const TextStyle(fontWeight: FontWeight.bold)),

      subtitle: Text("$title\n$duration"),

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

// =====================================================
// PROJECT CARD
// =====================================================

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
        height: 38,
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
            style: TextStyle(color: Colors.white, fontSize: 13),
          ),
        ),
      ),
    ),
  );
}
