import 'package:firstproject/educationapp/certificate.dart';
import 'package:firstproject/educationapp/lesson.dart';
import 'package:flutter/material.dart';

class Quiz11 extends StatefulWidget {
  const Quiz11({super.key});

  @override
  State<Quiz11> createState() => _Quiz11ScreenState();
}

class _Quiz11ScreenState extends State<Quiz11> {
  int currentQuestion = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "What is deployment?",
      "options": [
        "Making an app available to users",
        "Writing a variable",
        "Creating a widget",
        "Changing a color",
      ],
      "answer": "Making an app available to users",
    },
    {
      "question": "Which command builds an Android APK?",
      "options": [
        "flutter build apk",
        "flutter make apk",
        "flutter create apk",
        "flutter apk",
      ],
      "answer": "flutter build apk",
    },
    {
      "question": "Which file contains Flutter dependencies?",
      "options": ["pubspec.yaml", "main.dart", "index.html", "build.txt"],
      "answer": "pubspec.yaml",
    },
    {
      "question": "What is APK?",
      "options": [
        "Android application package",
        "Android program key",
        "Application project kit",
        "Android package key",
      ],
      "answer": "Android application package",
    },
    {
      "question": "Where can Android apps be published?",
      "options": ["Google Play Store", "Photoshop", "VS Code", "Excel"],
      "answer": "Google Play Store",
    },
  ];

  void checkAnswer(String answer) {
    if (answer == questions[currentQuestion]["answer"]) {
      score++;
    }

    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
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
                      builder: (context) => const CertificateScreen(),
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
                    currentQuestion = 0;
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
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Lesson 11 Quiz",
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
                "Question ${currentQuestion + 1}/${questions.length}",
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),
              const SizedBox(height: 20),
              Text(
                questions[currentQuestion]["question"],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 30),
              ...questions[currentQuestion]["options"].map<Widget>((option) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 15),

                  child: Center(
                    child: SizedBox(
                      width: 300,
                      height: 50,

                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.deepOrange,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),

                        onPressed: () {
                          checkAnswer(option);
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
