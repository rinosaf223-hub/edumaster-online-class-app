import 'package:firstproject/educationapp/certificate.dart';
import 'package:firstproject/educationapp/lesson.dart';
import 'package:flutter/material.dart';

class Quiz6 extends StatefulWidget {
  const Quiz6({super.key});

  @override
  State<Quiz6> createState() => _Quiz6ScreenState();
}

class _Quiz6ScreenState extends State<Quiz6> {
  int currentQuestion = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "What does state represent?",
      "options": ["Changing data", "Only colors", "Only text", "File names"],
      "answer": "Changing data",
    },
    {
      "question": "Which widget can maintain state?",
      "options": ["StatelessWidget", "StatefulWidget", "Text", "Icon"],
      "answer": "StatefulWidget",
    },
    {
      "question": "Which method updates the UI after state changes?",
      "options": ["setState", "updateUI", "changeState", "refresh"],
      "answer": "setState",
    },
    {
      "question": "Where is mutable state commonly stored?",
      "options": ["State object", "Text widget", "Container", "Icon"],
      "answer": "State object",
    },
    {
      "question": "What happens after setState?",
      "options": [
        "Widget rebuilds",
        "App closes",
        "Data deletes",
        "Screen locks",
      ],
      "answer": "Widget rebuilds",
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
          "Lesson 6 Quiz",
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
