import 'package:flutter/material.dart';

class Pyquiz2 extends StatefulWidget {
  const Pyquiz2({super.key});

  @override
  State<Pyquiz2> createState() => _PythonQuiz2ScreenState();
}

class _PythonQuiz2ScreenState extends State<Pyquiz2> {
  int question = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Which command checks Python installation?",
      "options": [
        "python --version",
        "python check",
        "python install",
        "python start",
      ],
      "answer": "python --version",
    },
    {
      "question": "Which editor can be used for Python?",
      "options": ["VS Code", "Excel", "PowerPoint", "Paint"],
      "answer": "VS Code",
    },
    {
      "question": "Python files use which extension?",
      "options": [".py", ".dart", ".java", ".html"],
      "answer": ".py",
    },
  ];

  void answer(String value) {
    if (value == questions[question]["answer"]) {
      score++;
    }

    if (question < questions.length - 1) {
      setState(() {
        question++;
      });
    } else {
      showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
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
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return _buildQuiz();
  }

  Widget _buildQuiz() {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Python Quiz 2",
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
