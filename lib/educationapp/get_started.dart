import 'package:firstproject/educationapp/login.dart';
import 'package:flutter/material.dart';

class GetStartedScreen extends StatelessWidget {
  const GetStartedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFFF5722),
      body: Stack(
        children: [
          // 1. High-Resolution Study Desk Background Image
          Positioned.fill(
            child: Image.network(
              "https://images.unsplash.com/photo-1513258496099-48168024aec0?w=1080&auto=format&fit=crop&q=80",
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorBuilder: (context, error, stackTrace) {
                return Image.asset(
                  "assets/images/onboarding_bg.jpg",
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                  errorBuilder: (c, e, s) => Image.asset(
                    "assets/images/get_started_clean.jpg",
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    errorBuilder: (ctx, err, st) =>
                        Container(color: const Color(0xFFFF5722)),
                  ),
                );
              },
            ),
          ),

          // 2. Smooth Warm Orange Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0.0, 0.28, 0.48, 0.70, 1.0],
                  colors: [
                    Colors.transparent,
                    Color(0x15FF5722),
                    Color(0x95FF5722),
                    Color(0xFFFF5722),
                    Color(0xFFF15122),
                  ],
                ),
              ),
            ),
          ),

          // 3. Glowing 4-Point Sparkle Stars on the Right
          Positioned(
            top: size.height * 0.64,
            right: 40,
            child: const Icon(
              Icons.auto_awesome,
              size: 26,
              color: Colors.white,
            ),
          ),
          Positioned(
            top: size.height * 0.70,
            right: 24,
            child: Icon(
              Icons.auto_awesome,
              size: 18,
              color: Colors.white.withValues(alpha: 0.85),
            ),
          ),
          Positioned(
            top: size.height * 0.77,
            left: 55,
            child: Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.7),
                shape: BoxShape.circle,
              ),
            ),
          ),

          // 4. Foreground Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // App Brand Header (Logo + "EduMaster")
                  Row(
                    children: [
                      Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFF5722),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(
                                0xFFFF5722,
                              ).withValues(alpha: 0.35),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.school_rounded,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "EduMaster",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Color.fromARGB(255, 238, 239, 241),
                          letterSpacing: -0.3,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Headline
                  const Text(
                    "Empower Your\nMind with EduMaster!",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w800,
                      height: 1.22,
                      letterSpacing: -0.6,
                      shadows: [
                        Shadow(
                          color: Colors.black12,
                          offset: Offset(0, 2),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Subtitle
                  Text(
                    "Discover and explore various courses to enhance your knowledge.",
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.92),
                      fontSize: 15.5,
                      height: 1.45,
                      fontWeight: FontWeight.w400,
                      letterSpacing: 0.1,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Crisp White "Get Started >" Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const Login(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF1E293B),
                        elevation: 4,
                        shadowColor: Colors.black.withValues(alpha: 0.15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Get Started",
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1E293B),
                              letterSpacing: 0.2,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 15,
                            color: Color(0xFF1E293B),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
