import 'package:firstproject/educationapp/markcertification.dart';
import 'package:flutter/material.dart';

class Markquiz6 extends StatefulWidget {
  const Markquiz6({super.key});

  @override
  State<Markquiz6> createState() => _DigitalQuiz6State();
}

class _DigitalQuiz6State extends State<Markquiz6> {
  int question = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "What is digital marketing analytics?",
      "options": [
        "Measuring marketing performance",
        "Editing photos",
        "Writing software",
        "Building computers",
      ],
      "answer": "Measuring marketing performance",
    },
    {
      "question": "What does reach mean?",
      "options": [
        "Number of people who saw content",
        "Number of computers",
        "Website size",
        "Number of files",
      ],
      "answer": "Number of people who saw content",
    },
    {
      "question": "What is engagement?",
      "options": [
        "Interactions with content",
        "Computer memory",
        "Internet speed",
        "File size",
      ],
      "answer": "Interactions with content",
    },
    {
      "question": "Why do marketers use analytics?",
      "options": [
        "To improve campaigns",
        "To repair phones",
        "To create hardware",
        "To install software",
      ],
      "answer": "To improve campaigns",
    },
    {
      "question": "Which metric can show website visitors?",
      "options": ["Traffic", "Battery", "Storage", "Processor"],
      "answer": "Traffic",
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
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Text(score >= 4 ? "Quiz Passed 🎉" : "Quiz Failed ❌"),
          content: Text(
            "Your Score: $score / ${questions.length}\n\n"
            "${score >= 4 ? "Congratulations! You passed the quiz." : "You need at least 4 marks to get the certificate."}",
            style: const TextStyle(fontSize: 18),
          ),
          actions: [
            if (score >= 4)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                ),
                onPressed: () {
                  Navigator.pop(context);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Markcertification(),
                    ),
                  );
                },
                child: const Text(
                  "Finish",
                  style: TextStyle(color: Colors.white),
                ),
              )
            else
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                ),
                onPressed: () {
                  Navigator.pop(context);

                  setState(() {
                    question = 0;
                    score = 0;
                  });
                },
                child: const Text(
                  "Re-attend Quiz",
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
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Digital Marketing Quiz 6",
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
