import 'package:flutter/material.dart';

class Aiquiz3 extends StatefulWidget {
  const Aiquiz3({super.key});

  @override
  State<Aiquiz3> createState() => _AIQuiz3ScreenState();
}

class _AIQuiz3ScreenState extends State<Aiquiz3> {
  int question = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Deep Learning is based on?",
      "options": ["Neural Networks", "Keyboard", "Internet", "Storage"],
      "answer": "Neural Networks",
    },

    {
      "question": "Deep Learning is a part of?",
      "options": ["Machine Learning", "Web Design", "Networking", "Database"],
      "answer": "Machine Learning",
    },

    {
      "question": "Deep Learning requires?",
      "options": ["Large amount of data", "Printer", "Mouse", "Monitor"],
      "answer": "Large amount of data",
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

        builder: (context) => AlertDialog(
          title: const Text("Quiz Completed"),

          content: Text("Score : $score / ${questions.length}"),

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

        title: const Text("AI Quiz 3", style: TextStyle(color: Colors.white)),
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
