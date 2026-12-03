import 'package:firstproject/educationapp/markcertification.dart';
import 'package:flutter/material.dart';

class Markquiz5 extends StatefulWidget {
  const Markquiz5({super.key});

  @override
  State<Markquiz5> createState() => _DigitalQuiz5State();
}

class _DigitalQuiz5State extends State<Markquiz5> {
  int question = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Facebook marketing is mainly used for?",
      "options": [
        "Promoting businesses",
        "Editing videos only",
        "Writing code",
        "Playing offline games",
      ],
      "answer": "Promoting businesses",
    },
    {
      "question": "What can businesses create on Facebook?",
      "options": ["Business Page", "Operating System", "Database", "Keyboard"],
      "answer": "Business Page",
    },
    {
      "question": "Facebook Ads are used to?",
      "options": [
        "Reach targeted audiences",
        "Repair phones",
        "Create software",
        "Store files",
      ],
      "answer": "Reach targeted audiences",
    },
    {
      "question": "Which content can be posted on Facebook?",
      "options": [
        "Images and videos",
        "Only code",
        "Only documents",
        "Only numbers",
      ],
      "answer": "Images and videos",
    },
    {
      "question": "Facebook marketing can increase?",
      "options": [
        "Brand awareness",
        "Computer speed",
        "Battery life",
        "Storage space",
      ],
      "answer": "Brand awareness",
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Markcertification(),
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
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Digital Marketing Quiz 5",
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
