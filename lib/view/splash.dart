import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:todoapp/utils/custom_colors.dart';
import 'package:todoapp/view/homescreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final int particleCount = 15;
  final Random random = Random();

  @override
  void initState() {
    super.initState();
    // Navigate to Home after 4 seconds
    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  // ✨ Static particles
  List<Widget> buildParticles(Size size) {
    return List.generate(particleCount, (index) {
      double left = random.nextDouble() * size.width;
      double top = random.nextDouble() * size.height * 0.6;

      return Positioned(
        left: left,
        top: top,
        child: Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.5 + random.nextDouble() * 0.5),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.7),
                blurRadius: 4,
                spreadRadius: 1,
              ),
            ],
          ),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          // 🌈 Gradient background
          Container(
            height: size.height,
            width: size.width,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFf48fb1), Color(0xFFce93d8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // 🌟 Static particles
          ...buildParticles(size),

          // 🩷 Center content (glass circle + notebook)
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 💎 Glass-style circle with notebook
                Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        Colors.white.withOpacity(0.6),
                        Colors.white.withOpacity(0.2),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: darkPink.withOpacity(0.4),
                        blurRadius: 25,
                        spreadRadius: 3,
                      ),
                    ],
                    border: Border.all(
                      color: Colors.white.withOpacity(0.5),
                      width: 1.5,
                    ),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // 📒 Notebook background
                      Positioned(
                        top: 38,
                        child: Container(
                          height: 70,
                          width: 85,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.9),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: darkPink, width: 1.2),
                          ),
                        ),
                      ),

                      // ✅ Checklist items
                      Positioned(
                        top: 48,
                        left: 38,
                        child: Icon(Icons.check_circle,
                            color: darkPink, size: 16),
                      ),
                      Positioned(
                        top: 63,
                        left: 38,
                        child: Icon(Icons.check_circle,
                            color: darkPink, size: 16),
                      ),
                      Positioned(
                        top: 78,
                        left: 38,
                        child: Icon(Icons.radio_button_unchecked,
                            color: purple, size: 16),
                      ),

                      // ✏️ Pencil
                      const Positioned(
                        right: 30,
                        bottom: 35,
                        child: Icon(Icons.edit, color: Color(0xFF7C3AED), size: 28),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // 🩰 App Name
                Text(
                  'My To-Do List',
                  style: GoogleFonts.montserrat(
                    color: purple,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 10),

                // 💫 Tagline
                Text(
                  'Plan beautifully. Achieve gracefully.',
                  style: GoogleFonts.montserrat(
                    color: purple.withOpacity(0.9),
                    fontSize: 15,
                    fontStyle: FontStyle.italic,
                  ),
                ),

                const SizedBox(height: 40),

                // 🌼 Loading indicator
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: SizedBox(
                    width: 100,
                    child: LinearProgressIndicator(
                      color: darkPink,
                      backgroundColor: Colors.white30,
                      minHeight: 4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
