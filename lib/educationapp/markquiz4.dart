import 'package:flutter/material.dart';

class Markquiz4 extends StatefulWidget {
  const Markquiz4({super.key});

  @override
  State<Markquiz4> createState() => _DigitalQuiz4State();
}

class _DigitalQuiz4State extends State<Markquiz4> {
  int question = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Which Instagram feature is popular for short videos?",
      "options": ["Reels", "Excel", "Calculator", "Drive"],
      "answer": "Reels",
    },
    {
      "question": "What can Instagram Stories be used for?",
      "options": [
        "Sharing temporary content",
        "Writing code",
        "Editing software",
        "Building hardware",
      ],
      "answer": "Sharing temporary content",
    },
    {
      "question": "What is a hashtag used for?",
      "options": [
        "Discovering content",
        "Charging a phone",
        "Editing photos offline",
        "Installing apps",
      ],
      "answer": "Discovering content",
    },
    {
      "question": "What helps increase Instagram engagement?",
      "options": [
        "Useful content",
        "Deleting posts",
        "Ignoring followers",
        "Posting nothing",
      ],
      "answer": "Useful content",
    },
    {
      "question": "Instagram marketing can help businesses with?",
      "options": [
        "Brand visibility",
        "Computer repair",
        "Software installation",
        "File storage",
      ],
      "answer": "Brand visibility",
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
          "Digital Marketing Quiz 4",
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
