import 'package:flutter/material.dart';
import 'onboarding_screen_2.dart';

class OnboardingScreen1 extends StatelessWidget {
  const OnboardingScreen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5FFFC),

      body: SafeArea(
        child: Column(
          children: [

            const Spacer(),

            Stack(
              alignment: Alignment.center,

              children: [

                // Background Glow
                Container(
                  width: 260,
                  height: 260,

                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,

                    gradient: RadialGradient(
                      colors: [
                        Color(0x3300E0B8),
                        Colors.transparent,
                      ],

                      radius: 0.9,
                    ),
                  ),
                ),

                // Glass Container
                Container(
                  width: 280,
                  height: 280,

                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.55),

                    borderRadius:
                        BorderRadius.circular(40),

                    border: Border.all(
                      color: Colors.white.withOpacity(0.7),
                    ),

                    boxShadow: [
                      BoxShadow(
                        color:
                            Colors.black.withOpacity(0.05),

                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),

                // Main Icon
                Container(
                  width: 120,
                  height: 120,

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,

                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,

                      colors: [
                        Color(0xFF00C9A7),
                        Color(0xFF00E0B8),
                      ],
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: const Color(
                          0xFF00C9A7,
                        ).withOpacity(0.35),

                        blurRadius: 30,
                        spreadRadius: 5,
                      ),
                    ],
                  ),

                  child: const Icon(
                    Icons.health_and_safety_rounded,
                    color: Colors.white,
                    size: 60,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),

            // Heading
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 24,
              ),

              child: Text(
                'Your AI Health Assistant',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF009E7F),
                  height: 1.2,
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Description
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 36,
              ),

              child: Text(
                'Smart AI powered healthcare support for tracking wellness, symptoms, reports, and lifestyle.',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                  height: 1.8,
                ),
              ),
            ),

            const Spacer(),

            // NEXT BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 20,
              ),

              child: SizedBox(
                width: double.infinity,
                height: 58,

                child: ElevatedButton(
                  onPressed: () {

                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) =>
                            const OnboardingScreen2(),
                      ),
                    );
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF00C9A7),

                    elevation: 8,

                    shadowColor:
                        const Color(0xFF00C9A7)
                            .withOpacity(0.4),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                  ),

                  child: const Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,

                    children: [

                      Text(
                        "Next",

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(width: 8),

                      Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}