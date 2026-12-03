import 'package:firstproject/educationapp/certificate.dart';
import 'package:firstproject/educationapp/lesson.dart';
import 'package:flutter/material.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Which language is used in Flutter?",
      "options": ["Java", "Python", "Dart", "C++"],
      "answer": "Dart",
    },

    {
      "question": "Flutter is developed by?",
      "options": ["Microsoft", "Google", "Apple", "Meta"],
      "answer": "Google",
    },

    {
      "question": "Which widget is immutable?",
      "options": ["StatefulWidget", "StatelessWidget", "Container", "Column"],
      "answer": "StatelessWidget",
    },

    {
      "question": "Which company created Dart?",
      "options": ["Google", "Microsoft", "Oracle", "IBM"],
      "answer": "Google",
    },

    {
      "question": "Flutter is mainly used for?",
      "options": [
        "Game Development",
        "Mobile App Development",
        "Video Editing",
        "Networking",
      ],
      "answer": "Mobile App Development",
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
        builder: (context) {
          return AlertDialog(
            title: const Text("Quiz Completed 🎉"),

            content: Text(
              "Your Score : $score / ${questions.length}",
              style: const TextStyle(fontSize: 18),
            ),

            actions: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LessonScreen(),
                    ),
                  );
                },

                child: const Text("Finish"),
              ),
            ],
          );
        },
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
          "Flutter Quiz",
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
