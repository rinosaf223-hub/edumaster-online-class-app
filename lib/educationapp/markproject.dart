import 'package:flutter/material.dart';

class Markproject extends StatelessWidget {
  const Markproject({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        title: const Text(
          "Digital Marketing Project",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // PROJECT HEADER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.deepOrange,
                  borderRadius: BorderRadius.circular(15),
                ),

                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Icon(Icons.campaign, color: Colors.white, size: 50),

                    SizedBox(height: 15),

                    Text(
                      "Digital Marketing Campaign",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 8),

                    Text(
                      "Final Course Project",
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // PROJECT DESCRIPTION
              const Text(
                "Project Description",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                "Create your own digital marketing campaign "
                "using the concepts you learned throughout this course. "
                "Your project should demonstrate how digital marketing "
                "can be used to promote a brand, product or service.",
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 25),

              // PROJECT REQUIREMENTS
              const Text(
                "Project Requirements",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),

              projectRequirement(Icons.business, "Choose a Brand or Business"),

              projectRequirement(Icons.people, "Identify Your Target Audience"),

              projectRequirement(Icons.share, "Create a Social Media Strategy"),

              projectRequirement(Icons.web, "Plan Your Online Presence"),

              projectRequirement(Icons.campaign, "Create Marketing Content"),

              projectRequirement(
                Icons.analytics,
                "Track Marketing Performance",
              ),

              const SizedBox(height: 25),

              // PROJECT IDEAS
              const Text(
                "Project Ideas",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              const Text(
                "You can create a digital marketing campaign "
                "for any business or service, such as:",
                style: TextStyle(fontSize: 16, height: 1.5),
              ),

              const SizedBox(height: 10),

              const Text(
                "• Restaurant Marketing Campaign\n"
                "• Online Course Promotion\n"
                "• Clothing Brand Promotion\n"
                "• Small Business Social Media Campaign\n"
                "• Product Launch Campaign\n"
                "• Personal Brand Marketing",
                style: TextStyle(fontSize: 15, height: 1.7),
              ),

              const SizedBox(height: 25),

              // CREATE YOUR OWN PROJECT
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.deepOrange, width: 1.5),
                ),

                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.lightbulb,
                          color: Colors.deepOrange,
                          size: 30,
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: Text(
                            "Create Your Own Marketing Project",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.deepOrange,
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 15),

                    Text(
                      "Now it's your turn! Choose a business, "
                      "product or service and create your own "
                      "digital marketing campaign.",
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.5,
                        color: Colors.black87,
                      ),
                    ),

                    SizedBox(height: 15),

                    Text(
                      "Use social media, content marketing, "
                      "audience targeting and analytics to "
                      "create your marketing strategy.",
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget projectRequirement(IconData icon, String title) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),

      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.deepOrange,

          child: Icon(icon, color: Colors.white),
        ),

        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      ),
    );
  }
}
