import 'package:flutter/material.dart';

class Markquiz2 extends StatefulWidget {
  const Markquiz2({super.key});

  @override
  State<Markquiz2> createState() => _DigitalQuiz2State();
}

class _DigitalQuiz2State extends State<Markquiz2> {
  int question = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "What is a target audience?",
      "options": [
        "Specific group of customers",
        "Random computer",
        "Marketing software",
        "Website code",
      ],
      "answer": "Specific group of customers",
    },
    {
      "question": "Which is an online marketing channel?",
      "options": ["Email", "Notebook", "Chair", "Printer"],
      "answer": "Email",
    },
    {
      "question": "What does SEO stand for?",
      "options": [
        "Search Engine Optimization",
        "Social Email Operation",
        "Search Event Online",
        "System Engine Option",
      ],
      "answer": "Search Engine Optimization",
    },
    {
      "question": "What is a marketing campaign?",
      "options": [
        "Planned marketing activity",
        "Computer game",
        "Video player",
        "Mobile application",
      ],
      "answer": "Planned marketing activity",
    },
    {
      "question": "Why is audience research important?",
      "options": [
        "To understand customers",
        "To repair devices",
        "To create games",
        "To install software",
      ],
      "answer": "To understand customers",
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
          "Digital Marketing Quiz 2",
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
