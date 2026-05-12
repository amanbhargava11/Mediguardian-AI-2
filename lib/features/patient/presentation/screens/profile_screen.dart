import 'package:flutter/material.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Widget _tile(
    IconData icon,
    String title,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: GlassCard(
        child: Row(
          children: [
            Icon(icon),

            const SizedBox(width: 14),

            Expanded(
              child: Text(
                title,
                style:
                    AppTextStyles.titleMedium,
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
              children: [
                Container(
                  width: 110,
                  height: 110,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color:
                        Colors.white.withOpacity(0.5),
                  ),
                  child: const Icon(
                    Icons.person_rounded,
                    size: 56,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  'Aman Bhargava',
                  style:
                      AppTextStyles.headlineMedium,
                ),

                const SizedBox(height: 8),

                Text(
                  'Patient ID: MG-2026',
                  style:
                      AppTextStyles.bodyMedium,
                ),

                const SizedBox(height: 32),

                _tile(
                  Icons.medical_information_rounded,
                  'Medical Information',
                ),

                _tile(
                  Icons.settings_rounded,
                  'Settings',
                ),

                _tile(
                  Icons.notifications_rounded,
                  'Notifications',
                ),

                _tile(
                  Icons.security_rounded,
                  'Privacy & Security',
                ),

                const SizedBox(height: 24),

                PrimaryButton(
                  text: 'Edit Profile',
                  icon: Icons.edit_rounded,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}