import 'package:firstproject/educationapp/certificate.dart';
import 'package:firstproject/educationapp/pycertificate.dart';
import 'package:flutter/material.dart';

class Pyquiz6 extends StatefulWidget {
  const Pyquiz6({super.key});

  @override
  State<Pyquiz6> createState() => _PythonQuiz6ScreenState();
}

class _PythonQuiz6ScreenState extends State<Pyquiz6> {
  int question = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Which keyword is used to create a class?",
      "options": ["class", "object", "struct", "new"],
      "answer": "class",
    },
    {
      "question": "An object is created from a?",
      "options": ["Class", "Loop", "Variable", "Function only"],
      "answer": "Class",
    },
    {
      "question": "Which concept allows a class to use another class?",
      "options": ["Inheritance", "Looping", "Iteration", "Casting"],
      "answer": "Inheritance",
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
          title: Text(score >= 2 ? "Quiz Passed 🎉" : "Quiz Failed ❌"),
          content: Text(
            "Your Score: $score / ${questions.length}\n\n"
            "${score >= 2 ? "Congratulations! You passed the quiz." : "You need at least 2 marks to get the certificate."}",
            style: const TextStyle(fontSize: 18),
          ),
          actions: [
            if (score >= 2)
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                ),
                onPressed: () {
                  Navigator.pop(context);

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const Pycertificate(),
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
          "Python Quiz 6",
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
