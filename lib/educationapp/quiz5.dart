import 'package:firstproject/educationapp/certificate.dart';
import 'package:firstproject/educationapp/lesson.dart';
import 'package:flutter/material.dart';

class Quiz5 extends StatefulWidget {
  const Quiz5({super.key});

  @override
  State<Quiz5> createState() => _Quiz5ScreenState();
}

class _Quiz5ScreenState extends State<Quiz5> {
  int currentQuestion = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Which class is used for navigation?",
      "options": ["Navigator", "Container", "Column", "Scaffold"],
      "answer": "Navigator",
    },
    {
      "question": "Which method opens a new screen?",
      "options": [
        "Navigator.push",
        "Navigator.open",
        "Navigator.start",
        "Navigator.show",
      ],
      "answer": "Navigator.push",
    },
    {
      "question": "Which method goes back to the previous screen?",
      "options": [
        "Navigator.pop",
        "Navigator.close",
        "Navigator.backScreen",
        "Navigator.previous",
      ],
      "answer": "Navigator.pop",
    },
    {
      "question": "Which class creates a material page route?",
      "options": [
        "MaterialPageRoute",
        "PageRouteText",
        "ScreenRoute",
        "FlutterRoute",
      ],
      "answer": "MaterialPageRoute",
    },
    {
      "question": "What is used to move between Flutter screens?",
      "options": ["Navigation", "Database", "Animation", "Storage"],
      "answer": "Navigation",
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
          "Lesson 5 Quiz",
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
