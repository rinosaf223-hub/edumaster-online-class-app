import 'package:firstproject/educationapp/certificate.dart';
import 'package:firstproject/educationapp/lesson.dart';
import 'package:flutter/material.dart';

class Quiz10 extends StatefulWidget {
  const Quiz10({super.key});

  @override
  State<Quiz10> createState() => _Quiz10ScreenState();
}

class _Quiz10ScreenState extends State<Quiz10> {
  int currentQuestion = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "What does UI stand for?",
      "options": [
        "User Interface",
        "User Internet",
        "Universal Input",
        "User Integration",
      ],
      "answer": "User Interface",
    },
    {
      "question": "Which widget is useful for creating a button?",
      "options": ["ElevatedButton", "Text", "Column", "Container"],
      "answer": "ElevatedButton",
    },
    {
      "question": "Which property controls text size?",
      "options": ["fontSize", "textWidth", "sizeText", "fontHeight"],
      "answer": "fontSize",
    },
    {
      "question": "Which property makes text bold?",
      "options": ["fontWeight", "textBold", "boldText", "fontStyle"],
      "answer": "fontWeight",
    },
    {
      "question": "Which widget is commonly used to create a card-like UI?",
      "options": ["Card", "Text", "Icon", "Row"],
      "answer": "Card",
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
          "Lesson 10 Quiz",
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
