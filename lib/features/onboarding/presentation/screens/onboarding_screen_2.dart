import 'package:flutter/material.dart';
import 'onboarding_screen_3.dart';

class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF5FFFC),

      body: SafeArea(
        child: Column(
          children: [

            const Spacer(),

            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,

              children: [

                // Glass Card
                Container(
                  width: 250,
                  height: 250,

                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.45),

                    borderRadius:
                        BorderRadius.circular(36),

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

                // AI Summary Card
                Positioned(
                  top: -25,
                  right: -15,

                  child: Container(
                    width: 170,

                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color:
                          Colors.white.withOpacity(0.65),

                      borderRadius:
                          BorderRadius.circular(24),

                      boxShadow: [
                        BoxShadow(
                          color: Colors.black
                              .withOpacity(0.04),

                          blurRadius: 16,
                        ),
                      ],
                    ),

                    child: Column(
                      children: [

                        const Row(
                          children: [

                            Icon(
                              Icons.medical_services_rounded,
                              color:
                                  Color(0xFF00C9A7),
                            ),

                            SizedBox(width: 8),

                            Text(
                              'AI Summary',

                              style: TextStyle(
                                fontSize: 16,
                                fontWeight:
                                    FontWeight.bold,
                                color:
                                    Color(0xFF00A884),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        ...List.generate(
                          3,
                          (index) => Container(
                            margin:
                                const EdgeInsets.only(
                              bottom: 8,
                            ),

                            height: 8,

                            decoration: BoxDecoration(
                              color: const Color(
                                0xFFE0E0E0,
                              ),

                              borderRadius:
                                  BorderRadius
                                      .circular(
                                20,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Upload Icon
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
                    Icons.cloud_upload_rounded,
                    color: Colors.white,
                    size: 70,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 60),

            // Heading
            const Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 30,
              ),

              child: Text(
                'Medical Reports in One Place',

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
                'Upload scans, prescriptions, and reports securely while AI organizes everything instantly.',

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
                            const OnboardingScreen3(),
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
}