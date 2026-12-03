import 'package:flutter/material.dart';

class Flutproject extends StatelessWidget {
  const Flutproject({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Final Project",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // PROJECT HEADER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  borderRadius: BorderRadius.circular(15),
                ),

                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Icon(Icons.assignment, color: Colors.white, size: 50),

                    SizedBox(height: 15),

                    Text(
                      "Flutter Education App",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Final Course Project",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // PROJECT DESCRIPTION
              const Text(
                "Project Description",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                "Create a complete Flutter education application "
                "where students can register, login, view courses, "
                "watch lessons, complete quizzes and manage their profile.",
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 25),

              // PROJECT REQUIREMENTS
              const Text(
                "Project Requirements",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),

              projectRequirement(Icons.login, "Login and Registration"),

              projectRequirement(Icons.home, "Home Screen"),

              projectRequirement(Icons.menu_book, "Course Listing"),

              projectRequirement(Icons.video_library, "Video Lessons"),

              projectRequirement(Icons.quiz, "Quiz Section"),

              projectRequirement(Icons.payment, "Payment Screen"),

              projectRequirement(Icons.person, "Student Profile"),

              projectRequirement(Icons.workspace_premium, "Certificate"),

              const SizedBox(height: 25),

              // WHAT YOU HAVE TO BUILD
              const Text(
                "What You Have To Build",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                "Build the complete application using Flutter. "
                "Connect all screens using navigation and create "
                "a clean and user-friendly interface.",
                style: TextStyle(fontSize: 16, height: 1.5),
              ),

              const SizedBox(height: 30),

              // SUBMIT PROJECT BUTTON
              // CREATE YOUR OWN PROJECT
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.deepOrange, width: 1.5),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.lightbulb,
                          color: Colors.deepOrange,
                          size: 30,
                        ),

                        SizedBox(width: 10),

                        Text(
                          "Create Your Own Project",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Now it's your turn! Create your own Flutter "
                      "application using the features you learned in this course.",
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.black87,
                      ),
                    ),

                    const SizedBox(height: 10),

                    const Text(
                      "Your project should include:",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Use your creativity and build an application "
                      "of your own choice using Flutter.",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget projectRequirement(IconData icon, String title) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),

      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.deepOrange,

          child: Icon(icon, color: Colors.white),
        ),

        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      ),
    );
  }
}
