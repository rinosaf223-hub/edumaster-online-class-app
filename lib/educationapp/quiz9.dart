import 'package:firstproject/educationapp/certificate.dart';
import 'package:firstproject/educationapp/lesson.dart';
import 'package:flutter/material.dart';

class Quiz9 extends StatefulWidget {
  const Quiz9({super.key});

  @override
  State<Quiz9> createState() => _Quiz9ScreenState();
}

class _Quiz9ScreenState extends State<Quiz9> {
  int currentQuestion = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "What is authentication?",
      "options": [
        "Verifying a user's identity",
        "Changing colors",
        "Creating widgets",
        "Displaying images",
      ],
      "answer": "Verifying a user's identity",
    },
    {
      "question": "Which is commonly used for login?",
      "options": [
        "Email and password",
        "Image and color",
        "Text and icon",
        "Row and Column",
      ],
      "answer": "Email and password",
    },
    {
      "question": "Which Firebase service handles user login?",
      "options": [
        "Firebase Authentication",
        "Firebase Storage",
        "Firebase Hosting",
        "Firebase Analytics",
      ],
      "answer": "Firebase Authentication",
    },
    {
      "question": "What should a password be?",
      "options": [
        "Kept secure",
        "Shared publicly",
        "Displayed on screen",
        "Stored in a Text widget",
      ],
      "answer": "Kept secure",
    },
    {
      "question": "What is logout used for?",
      "options": [
        "End the user's session",
        "Delete the app",
        "Change the UI",
        "Create a database",
      ],
      "answer": "End the user's session",
    },
  ];

  void checkAnswer(String answer) {
    if (answer == questions[currentQuestion]["answer"]) {
      score++;
    }

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
      });
    } else {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: const Text("Quiz Completed 🎉"),
          content: Text(
            "Your Score : $score / ${questions.length}",
            style: const TextStyle(fontSize: 18),
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepOrange,
              ),
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LessonScreen()),
                );
              },
              child: const Text(
                "Finish",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Lesson 9 Quiz",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Question ${currentQuestion + 1}/${questions.length}",
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const SizedBox(height: 20),
              Text(
                questions[currentQuestion]["question"],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              ...questions[currentQuestion]["options"].map<Widget>((option) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),

                  child: Center(
                    child: SizedBox(
                      width: 300,
                      height: 50,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        onPressed: () {
                          checkAnswer(option);
                        },

                        child: Text(
                          option,
                          textAlign: TextAlign.center,

                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}
