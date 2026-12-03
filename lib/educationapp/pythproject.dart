import 'package:flutter/material.dart';

class Pythproject extends StatelessWidget {
  const Pythproject({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Python Project",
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
                    Icon(Icons.code, color: Colors.white, size: 50),

                    SizedBox(height: 15),

                    Text(
                      "Python Application",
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

              // DESCRIPTION
              const Text(
                "Project Description",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                "Create your own Python application using "
                "the concepts you learned throughout this course. "
                "The project should demonstrate your understanding "
                "of Python programming and problem solving.",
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

              projectRequirement(Icons.code, "Python Programming"),

              projectRequirement(Icons.data_object, "Variables and Data Types"),

              projectRequirement(Icons.loop, "Loops and Conditions"),

              projectRequirement(Icons.functions, "Functions"),

              projectRequirement(Icons.category, "Object-Oriented Programming"),

              projectRequirement(Icons.storage, "Data Handling"),

              const SizedBox(height: 25),

              // PROJECT IDEAS
              const Text(
                "Project Ideas",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                "You can create any Python project of your choice, "
                "such as:",
                style: TextStyle(fontSize: 16, height: 1.5),
              ),

              const SizedBox(height: 10),

              const Text(
                "• Student Management System\n"
                "• Quiz Application\n"
                "• Calculator\n"
                "• To-Do List Application\n"
                "• Expense Tracker\n"
                "• Library Management System",
                style: TextStyle(fontSize: 15, height: 1.7),
              ),

              const SizedBox(height: 25),

              // CREATE YOUR OWN PROJECT
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.deepOrange, width: 1.5),
                ),

                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.lightbulb,
                          color: Colors.deepOrange,
                          size: 30,
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            "Create Your Own Python Project",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepOrange,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    Text(
                      "Now it's your turn! Use the Python "
                      "concepts you learned in this course and "
                      "build an application of your own choice.",
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: 15),

                    Text(
                      "Try to use variables, conditions, loops, "
                      "functions and classes in your project.",
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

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
