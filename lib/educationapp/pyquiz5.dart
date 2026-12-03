import 'package:flutter/material.dart';

class Pyquiz5 extends StatefulWidget {
  const Pyquiz5({super.key});

  @override
  State<Pyquiz5> createState() => _PythonQuiz5ScreenState();
}

class _PythonQuiz5ScreenState extends State<Pyquiz5> {
  int question = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Which keyword creates a function?",
      "options": ["function", "def", "fun", "create"],
      "answer": "def",
    },
    {
      "question": "What can a function return?",
      "options": ["A value", "Only text", "Only numbers", "Nothing"],
      "answer": "A value",
    },
    {
      "question": "What is used to pass data into a function?",
      "options": ["Parameters", "Loops", "Classes", "Comments"],
      "answer": "Parameters",
    },
  ];

  void answer(String value) {
    if (value == questions[question]["answer"]) {
      score++;
    }

    if (question < questions.length - 1) {
      setState(() => question++);
    } else {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("Quiz Completed"),
          content: Text("Score: $score / ${questions.length}"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text("Finish"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Python Quiz 5",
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
                "Question ${question + 1}/${questions.length}",
                style: const TextStyle(color: Colors.grey, fontSize: 18),
              ),
              const SizedBox(height: 25),
              Text(
                questions[question]["question"],
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              ...questions[question]["options"].map<Widget>((option) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),

                  child: Center(
                    child: SizedBox(
                      width: 250,
                      height: 50,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        onPressed: () {
                          answer(option);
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
