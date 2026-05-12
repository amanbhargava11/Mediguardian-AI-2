import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../../../shared/widgets/inputs/custom_textfield.dart';
import '../../controller/auth_controller.dart';
import '../widgets/auth_header.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AuthController());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.softBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 20),

                const AuthHeader(
                  title: 'Create Account',
                  subtitle:
                      'Join MediGuardian AI for smarter healthcare tracking.',
                  icon: Icons.person_add_alt_rounded,
                ),

                const SizedBox(height: 40),

                GlassCard(
                  child: Column(
                    children: [
                      CustomTextField(
                        controller:
                            controller.signupNameController,
                        hintText: 'Full Name',
                        prefixIcon:
                            const Icon(Icons.person),
                      ),

                      const SizedBox(height: 18),

                      CustomTextField(
                        controller: controller
                            .signupEmailController,
                        hintText: 'Email Address',
                        prefixIcon:
                            const Icon(Icons.email),
                      ),

                      const SizedBox(height: 18),

                      CustomTextField(
                        controller: controller
                            .signupPhoneController,
                        hintText: 'Phone Number',
                        prefixIcon:
                            const Icon(Icons.phone),
                      ),

                      const SizedBox(height: 18),

                      CustomTextField(
                        controller: controller
                            .signupPasswordController,
                        hintText: 'Password',
                        obscureText: true,
                        prefixIcon:
                            const Icon(Icons.lock),
                      ),

                      const SizedBox(height: 18),

                      CustomTextField(
                        controller: controller
                            .signupConfirmPasswordController,
                        hintText: 'Confirm Password',
                        obscureText: true,
                        prefixIcon:
                            const Icon(Icons.lock),
                      ),

                      const SizedBox(height: 28),

                      PrimaryButton(
                        text: 'Create Account',
                        icon:
                            Icons.arrow_forward_rounded,
                        onPressed: controller.signup,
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