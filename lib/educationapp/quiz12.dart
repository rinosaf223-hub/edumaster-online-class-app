import 'package:firstproject/educationapp/certificate.dart';
import 'package:flutter/material.dart';

class Quiz12 extends StatefulWidget {
  const Quiz12({super.key});

  @override
  State<Quiz12> createState() => _Quiz12ScreenState();
}

class _Quiz12ScreenState extends State<Quiz12> {
  int currentQuestion = 0;
  int score = 0;

  final List<Map<String, dynamic>> questions = [
    {
      "question": "Which language is used to develop Flutter apps?",
      "options": ["Dart", "Java", "Python", "C++"],
      "answer": "Dart",
    },
    {
      "question": "Which widget provides the basic app screen structure?",
      "options": ["Scaffold", "Text", "Icon", "Row"],
      "answer": "Scaffold",
    },
    {
      "question": "Which widget is used for vertical layouts?",
      "options": ["Column", "Row", "Stack", "Container"],
      "answer": "Column",
    },
    {
      "question": "Which method navigates to another screen?",
      "options": [
        "Navigator.push",
        "Navigator.open",
        "Navigator.start",
        "Navigator.go",
      ],
      "answer": "Navigator.push",
    },
    {
      "question": "Which service can be used as a backend for Flutter?",
      "options": ["Firebase", "Photoshop", "Excel", "PowerPoint"],
      "answer": "Firebase",
    },
    {
      "question": "Which format is commonly used when working with APIs?",
      "options": ["JSON", "PSD", "MP4", "DOCX"],
      "answer": "JSON",
    },
    {
      "question": "Which widget can maintain changing data?",
      "options": ["StatefulWidget", "StatelessWidget", "Text", "Icon"],
      "answer": "StatefulWidget",
    },
    {
      "question": "Which command creates a Flutter project?",
      "options": [
        "flutter create",
        "flutter new",
        "flutter make",
        "flutter project",
      ],
      "answer": "flutter create",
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
          title: const Text("Quiz Completed 🎉"),
          content: Text(
            "Your Score : $score / ${questions.length}",
            style: const TextStyle(fontSize: 18),
          ),
          actions: [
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
          "Lesson 12 Quiz",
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
