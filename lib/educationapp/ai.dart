import 'package:firstproject/educationapp/homescreen.dart';
import 'package:firstproject/educationapp/mycourse.dart';
import 'package:firstproject/educationapp/profile.dart';
import 'package:firstproject/educationapp/staffs.dart';
import 'package:flutter/material.dart';

class Ai extends StatelessWidget {
  const Ai({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text("AI Course", style: TextStyle(color: Colors.white)),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 9.0),
                child: Container(
                  height: 190,
                  width: 580,
                  child: ClipRRect(
                    child: Image.network(
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRuR1ByCuXy5ely3anyqDneSo4dZaLdc8XWHc0f-wn7yMQ7WF-GBcgD9pCm&s=10",
                      width: double.infinity,
                      height: 200,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      "Artificial Intelligence",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: const [
                        Icon(Icons.star, color: Colors.orange),

                        SizedBox(width: 5),

                        Text(
                          "5.0 (4,100 Students)",
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "₹1499",
                      style: TextStyle(
                        fontSize: 30,
                        color: Colors.deepPurple,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Icon(Icons.schedule),
                            SizedBox(height: 5),
                            Text("4 Months"),
                          ],
                        ),

                        Column(
                          children: [
                            Icon(Icons.play_circle),
                            SizedBox(height: 5),
                            Text("6 Videos"),
                          ],
                        ),

                        Column(
                          children: [
                            Icon(Icons.assignment),
                            SizedBox(height: 5),
                            Text("1 Project"),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "Course Description",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Master Artificial Intelligence, Machine Learning, "
                      "Deep Learning, ChatGPT APIs, Computer Vision, NLP "
                      "and build industry-level AI applications.",
                      style: TextStyle(fontSize: 16),
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "Course Includes",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),

                    const SizedBox(height: 15),

                    const ListTile(
                      leading: Icon(Icons.check_circle, color: Colors.green),
                      title: Text("6 Video Lessons"),
                    ),

                    const ListTile(
                      leading: Icon(Icons.check_circle, color: Colors.green),
                      title: Text("Download Notes"),
                    ),

                    const ListTile(
                      leading: Icon(Icons.check_circle, color: Colors.green),
                      title: Text("Certificate"),
                    ),

                    const ListTile(
                      leading: Icon(Icons.check_circle, color: Colors.green),
                      title: Text("Lifetime Access"),
                    ),

                    const SizedBox(height: 25),
                    Center(
                      child: SizedBox(
                        width: 200,
                        height: 55,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ChooseStaffScreen(),
                              ),
                            );
                          },
                          child: const Text(
                            "Choose Staff",
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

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
