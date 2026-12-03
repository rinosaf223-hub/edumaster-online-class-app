import 'package:flutter/material.dart';

class Markquiz1 extends StatefulWidget {
  const Markquiz1({super.key});

  @override
  State<Markquiz1> createState() => _DigitalQuizState();
}

class _DigitalQuizState extends State<Markquiz1> {
  int question = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Digital Marketing is mainly used for?",
      "options": [
        "Online promotion",
        "Cooking",
        "Car repair",
        "Building houses",
      ],
      "answer": "Online promotion",
    },
    {
      "question": "Which is a digital marketing platform?",
      "options": ["Instagram", "Calculator", "Notepad", "Paint"],
      "answer": "Instagram",
    },
    {
      "question": "Digital Marketing helps businesses to?",
      "options": [
        "Reach customers",
        "Repair computers",
        "Print books",
        "Build roads",
      ],
      "answer": "Reach customers",
    },
    {
      "question": "Which device can be used for digital marketing?",
      "options": ["Smartphone", "Chair", "Table", "Cup"],
      "answer": "Smartphone",
    },
    {
      "question": "The main goal of marketing is to?",
      "options": [
        "Reach the target audience",
        "Play games",
        "Watch movies",
        "Write documents",
      ],
      "answer": "Reach the target audience",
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
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Digital Marketing Quiz 1",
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
                style: const TextStyle(fontSize: 18, color: Colors.grey),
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
