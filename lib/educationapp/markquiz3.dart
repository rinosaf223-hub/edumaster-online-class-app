import 'package:flutter/material.dart';

class Markquiz3 extends StatefulWidget {
  const Markquiz3({super.key});

  @override
  State<Markquiz3> createState() => _DigitalQuiz3State();
}

class _DigitalQuiz3State extends State<Markquiz3> {
  int question = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Which platform is commonly used for social media marketing?",
      "options": ["Instagram", "Calculator", "File Explorer", "Notepad"],
      "answer": "Instagram",
    },
    {
      "question": "What does social media help brands build?",
      "options": [
        "Audience engagement",
        "Computer hardware",
        "Operating systems",
        "Printers",
      ],
      "answer": "Audience engagement",
    },
    {
      "question": "What is social media content?",
      "options": [
        "Posts, images and videos",
        "Computer cables",
        "Hard drives",
        "Keyboard keys",
      ],
      "answer": "Posts, images and videos",
    },
    {
      "question": "What is engagement?",
      "options": [
        "Likes, comments and shares",
        "Computer storage",
        "Website coding",
        "File downloading",
      ],
      "answer": "Likes, comments and shares",
    },
    {
      "question": "Why should brands post consistently?",
      "options": [
        "To stay connected with the audience",
        "To repair computers",
        "To increase storage",
        "To install apps",
      ],
      "answer": "To stay connected with the audience",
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
          "Digital Marketing Quiz 3",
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
