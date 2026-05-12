import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PermissionsScreen extends StatelessWidget {
  const PermissionsScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final permissions = [

      {
        'icon': Icons.camera_alt_rounded,
        'title': 'Camera',
        'subtitle': 'Scan reports and prescriptions',
      },

      {
        'icon': Icons.notifications_active_rounded,
        'title': 'Notifications',
        'subtitle': 'Medication and health reminders',
      },

      {
        'icon': Icons.folder_rounded,
        'title': 'Storage',
        'subtitle': 'Upload reports and documents',
      },

      {
        'icon': Icons.mic_rounded,
        'title': 'Microphone',
        'subtitle': 'Voice AI conversations',
      },
    ];

    return Scaffold(

      backgroundColor: const Color(0xFFF7FCFA),

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFF7FCFA),
              Color(0xFFEAF8F4),
            ],
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),

            child: Column(
              children: [

                const SizedBox(height: 40),

                // SECURITY ICON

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
                        color: const Color(0xFF00C9A7)
                            .withValues(alpha: 0.30),

                        blurRadius: 30,
                        spreadRadius: 4,
                      ),
                    ],
                  ),

                  child: const Icon(
                    Icons.security_rounded,
                    color: Colors.white,
                    size: 60,
                  ),
                ),

                const SizedBox(height: 40),

                // TITLE

                const Text(
                  'Enable Permissions',

                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF009E7F),
                  ),
                ),

                const SizedBox(height: 18),

                // SUBTITLE

                const Text(
                  'Allow essential permissions for the best healthcare experience.',

                  textAlign: TextAlign.center,

                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                    height: 1.8,
                  ),
                ),

                const SizedBox(height: 40),

                // PERMISSION LIST

                Expanded(
                  child: ListView.builder(

                    itemCount: permissions.length,

                    itemBuilder: (
                      context,
                      index,
                    ) {

                      final item = permissions[index];

                      return Container(
                        margin: const EdgeInsets.only(
                          bottom: 18,
                        ),

                        padding: const EdgeInsets.all(18),

                        decoration: BoxDecoration(
                          color: Colors.white
                              .withValues(alpha: 0.60),

                          borderRadius:
                              BorderRadius.circular(26),

                          boxShadow: [
                            BoxShadow(
                              color: Colors.black
                                  .withValues(alpha: 0.04),

                              blurRadius: 14,
                            ),
                          ],
                        ),

                        child: Row(
                          children: [

                            // ICON

                            Container(
                              width: 56,
                              height: 56,

                              decoration:
                                  const BoxDecoration(
                                shape: BoxShape.circle,

                                gradient: LinearGradient(
                                  begin:
                                      Alignment.topLeft,

                                  end:
                                      Alignment
                                          .bottomRight,

                                  colors: [
                                    Color(
                                      0xFF00C9A7,
                                    ),
                                    Color(
                                      0xFF00E0B8,
                                    ),
                                  ],
                                ),
                              ),

                              child: Icon(
                                item['icon']
                                    as IconData,

                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(width: 18),

                            // TEXT

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment
                                        .start,

                                children: [

                                  Text(
                                    item['title']
                                        as String,

                                    style:
                                        const TextStyle(
                                      fontSize: 18,
                                      fontWeight:
                                          FontWeight
                                              .w600,

                                      color: Color(
                                        0xFF1E1E1E,
                                      ),
                                    ),
                                  ),

                                  const SizedBox(
                                    height: 4,
                                  ),

                                  Text(
                                    item['subtitle']
                                        as String,

                                    style:
                                        const TextStyle(
                                      fontSize: 14,
                                      color:
                                          Colors
                                              .black54,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // SWITCH

                            Switch(
                              value: true,

                              activeThumbColor:
                                  const Color(
                                0xFF00C9A7,
                              ),

                              onChanged: (_) {},
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),

                const SizedBox(height: 20),

                // CONTINUE BUTTON

                SizedBox(
                  width: double.infinity,
                  height: 58,

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(

                      backgroundColor:
                          const Color(0xFF00C9A7),

                      elevation: 0,

                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                          18,
                        ),
                      ),
                    ),

                    onPressed: () {

                      Get.offAllNamed(
                        '/login',
                      );
                    },

                    child: const Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,

                      children: [

                        Text(
                          'Continue',

                          style: TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight.bold,

                            color: Colors.white,
                          ),
                        ),

                        SizedBox(width: 10),

                        Icon(
                          Icons.arrow_forward_rounded,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}