import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../../../shared/widgets/inputs/custom_textfield.dart';
import '../../controller/auth_controller.dart';
import '../widgets/auth_header.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.softBackgroundGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 40),

                const AuthHeader(
                  title: 'Forgot Password',
                  subtitle:
                      'Enter your email to receive password reset instructions.',
                  icon: Icons.lock_reset_rounded,
                ),

                const SizedBox(height: 40),

                GlassCard(
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: controller
                            .forgotEmailController,
                        hintText: 'Email Address',
                        prefixIcon:
                            const Icon(Icons.email),
                      ),

                      const SizedBox(height: 28),

                      PrimaryButton(
                        text: 'Reset Password',
                        icon:
                            Icons.arrow_forward_rounded,
                        onPressed:
                            controller.forgotPassword,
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