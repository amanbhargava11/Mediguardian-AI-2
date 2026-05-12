import 'package:flutter/material.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class EmergencySOSScreen extends StatelessWidget {
  const EmergencySOSScreen({super.key});

  Widget _contact(
    String name,
    String number,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: GlassCard(
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    Colors.red.withOpacity(0.12),
              ),
              child: const Icon(
                Icons.call,
                color: Colors.red,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style:
                        AppTextStyles.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    number,
                    style:
                        AppTextStyles.bodyMedium,
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                Text(
                  'Emergency SOS',
                  style:
                      AppTextStyles.headlineMedium,
                ),

                const SizedBox(height: 30),

                Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color:
                        Colors.red.withOpacity(
                      0.12,
                    ),
                    borderRadius:
                        BorderRadius.circular(
                      30,
                    ),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.emergency_rounded,
                        color: Colors.red,
                        size: 70,
                      ),

                      const SizedBox(height: 18),

                      Text(
                        'Emergency Assistance',
                        style:
                            AppTextStyles.titleLarge,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        'Instantly connect with emergency contacts and healthcare services.',
                        textAlign: TextAlign.center,
                        style:
                            AppTextStyles.bodyMedium,
                      ),

                      const SizedBox(height: 28),

                      PrimaryButton(
                        text: 'Call Emergency',
                        icon: Icons.call_rounded,
                        onPressed: () {},
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                Text(
                  'Emergency Contacts',
                  style:
                      AppTextStyles.titleLarge,
                ),

                const SizedBox(height: 20),

                _contact(
                  'Family Contact',
                  '+91 9876543210',
                ),

                _contact(
                  'Personal Doctor',
                  '+91 9123456780',
                ),

                const SizedBox(height: 24),

                GlassCard(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Medical Information',
                        style:
                            AppTextStyles.titleLarge,
                      ),

                      const SizedBox(height: 16),

                      const Text(
                        'Blood Group: O+\nAllergies: None\nCondition: Healthy',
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