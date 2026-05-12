import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/patient_controller.dart';
import '../widgets/health_progress_section.dart';
import '../widgets/patient_header.dart';
import '../widgets/quick_actions_grid.dart';

class PatientDashboard extends StatelessWidget {
  const PatientDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(PatientController());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.softBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const PatientHeader(),

                const SizedBox(height: 30),

                const HealthProgressSection(),

                const SizedBox(height: 28),

                const GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.auto_awesome_rounded,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'AI Health Insight',
                          ),
                        ],
                      ),

                      SizedBox(height: 18),

                      Text(
                        'Your sleep consistency improved by 14% this week. Maintain hydration levels and continue your yoga sessions.',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                const GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.medication_rounded,
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Medication Reminder',
                          ),
                        ],
                      ),

                      SizedBox(height: 18),

                      Text(
                        'Vitamin D supplement scheduled at 08:00 PM today.',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                const PatientQuickActionsGrid(),

                const SizedBox(height: 30),

                GlassCard(
                  onTap: () {
                    Get.to(
                      () => const EmergencySOSScreen(),
                    );
                  },
                  child: const Row(
                    children: [
                      Icon(
                        Icons.emergency_rounded,
                        color: Colors.red,
                        size: 34,
                      ),

                      SizedBox(width: 16),

                      Expanded(
                        child: Text(
                          'Emergency SOS Access',
                        ),
                      ),

                      Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 18,
                      ),
                    ],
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

class EmergencySOSScreen extends StatelessWidget {
  const EmergencySOSScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}