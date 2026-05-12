import 'package:flutter/material.dart';

class OnboardingScreen3 extends StatelessWidget {
  const OnboardingScreen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FCFA),

      body: SafeArea(
        child: Column(
          children: [

            const Spacer(),

            Stack(
              alignment: Alignment.center,

              children: [

                // Background Glow
                Container(
                  width: 290,
                  height: 290,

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

                // Health Cards
                Wrap(
                  spacing: 18,
                  runSpacing: 18,
                  alignment: WrapAlignment.center,

                  children: [

                    _healthCard(
                      Icons.water_drop_rounded,
                      'Water',
                    ),

                    _healthCard(
                      Icons.restaurant_rounded,
                      'Diet',
                    ),

                    _healthCard(
                      Icons.self_improvement_rounded,
                      'Yoga',
                    ),

                    _healthCard(
                      Icons.medication_rounded,
                      'Medicine',
                    ),
                  ],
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
                'Track Healthy Lifestyle',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 30,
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
                horizontal: 34,
              ),

              child: Text(
                'Monitor hydration, diet plans, yoga sessions, medications, and wellness activities daily.',

                textAlign: TextAlign.center,

                style: TextStyle(
                  fontSize: 16,
                  color: Colors.black54,
                  height: 1.8,
                ),
              ),
            ),

            const Spacer(),

            // GET STARTED BUTTON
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

                    // NAVIGATION
                    Navigator.pushReplacementNamed(
                      context,
                      '/login',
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
                        "Get Started",

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                              FontWeight.bold,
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

  static Widget _healthCard(
    IconData icon,
    String label,
  ) {
    return Container(
      width: 120,
      height: 120,

      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.60),

        borderRadius:
            BorderRadius.circular(28),

        boxShadow: [
          BoxShadow(
            color: const Color(0xFF00C9A7)
                .withOpacity(0.08),

            blurRadius: 24,
            spreadRadius: 2,
          ),
        ],
      ),

      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Container(
            width: 58,
            height: 58,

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
                  color: const Color(0xFF00C9A7)
                      .withOpacity(0.25),

                  blurRadius: 16,
                ),
              ],
            ),

            child: Icon(
              icon,
              size: 28,
              color: Colors.white,
            ),
          ),

          const SizedBox(height: 14),

          Text(
            label,

            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1E1E1E),
            ),
          ),
        ],
      ),
    );
  }
}