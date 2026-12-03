import 'package:firstproject/educationapp/homescreen.dart';
import 'package:firstproject/educationapp/markproject.dart';
import 'package:firstproject/educationapp/markquiz1.dart';
import 'package:firstproject/educationapp/markquiz6.dart';
import 'package:firstproject/educationapp/markvid1.dart';
import 'package:firstproject/educationapp/markvid2.dart';
import 'package:firstproject/educationapp/markvid3.dart';
import 'package:firstproject/educationapp/markvid4.dart';
import 'package:firstproject/educationapp/markvid5.dart';
import 'package:firstproject/educationapp/mycourse.dart';
import 'package:firstproject/educationapp/profile.dart';

import 'package:flutter/material.dart';

class Marklesson extends StatelessWidget {
  const Marklesson({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text("Lessons ", style: TextStyle(color: Colors.white)),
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
                    "Digital Marketing",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "5 Lessons • 4 Hours",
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
                    "Introduction to Digital Marketing",
                    "15 min",
                    true,
                    const Markvid1(),
                  ),

                  // LESSON 2
                  lessonCard(
                    context,
                    "Lesson 2",
                    "Digital Marketing Basics",
                    "20 min",
                    true,
                    const Markvid2(),
                  ),

                  // LESSON 3
                  lessonCard(
                    context,
                    "Lesson 3",
                    "Social Media Marketing",
                    "25 min",
                    true,
                    const Markvid3(),
                  ),

                  // LESSON 4
                  lessonCard(
                    context,
                    "Lesson 4",
                    "Digital Marketing Analytics",
                    "30 min",
                    true,
                    const Markvid4(),
                  ),

                  // LESSON 12
                  lessonCard(
                    context,
                    "Lesson 5",
                    "Final Digital Marketing Strategy",
                    "40 min",
                    true,
                    const Markvid5(),
                  ),
                  projectCard(
                    context,
                    "Digital Marketing Final Project",
                    "Create Your Own Digital Marketing Campaign",
                    const Markproject(),
                  ),

                  // LESSON 6

                  // LESSON 11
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

        child: const Icon(Icons.campaign, color: Colors.white),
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
