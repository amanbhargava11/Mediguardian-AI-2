import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_routes.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../../../shared/widgets/inputs/custom_textfield.dart';
import '../../controller/auth_controller.dart';
import '../widgets/auth_header.dart';
import '../widgets/social_login_buttons.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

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
                  title: 'Welcome Back',
                  subtitle:
                      'Login securely to continue your healthcare journey.',
                  icon: Icons.favorite_rounded,
                ),

                const SizedBox(height: 40),

                GlassCard(
                  child: Column(
                    children: [
                      CustomTextField(
                        controller:
                            controller.loginEmailController,
                        hintText: 'Email Address',
                        prefixIcon: const Icon(
                          Icons.email_outlined,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Obx(
                        () => CustomTextField(
                          controller: controller
                              .loginPasswordController,
                          hintText: 'Password',
                          obscureText: controller
                              .obscurePassword.value,
                          prefixIcon: const Icon(
                            Icons.lock_outline_rounded,
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              controller
                                      .obscurePassword
                                      .value =
                                  !controller
                                      .obscurePassword
                                      .value;
                            },
                            icon: Icon(
                              controller
                                      .obscurePassword
                                      .value
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      Row(
                        children: [
                          Obx(
                            () => Checkbox(
                              value:
                                  controller.rememberMe.value,
                              activeColor:
                                  AppColors.primary,
                              onChanged: (value) {
                                controller.rememberMe
                                    .value = value ?? false;
                              },
                            ),
                          ),

                          Text(
                            'Remember me',
                            style: AppTextStyles.bodyMedium,
                          ),

                          const Spacer(),

                          GestureDetector(
                            onTap: () {
                             Get.toNamed(AppRoutes.forgotPassword);
                              
                            },
                            child: Text(
                              'Forgot Password?',
                              style: AppTextStyles
                                  .bodyMedium
                                  .copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      PrimaryButton(
                        text: 'Login',
                        icon: Icons.arrow_forward_rounded,
                        onPressed: controller.login,
                      ),

                      const SizedBox(height: 26),

                      Row(
                        children: [
                          const Expanded(
                            child: Divider(
                              color: AppColors.border,
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(
                              horizontal: 12,
                            ),
                            child: Text(
                              'OR',
                              style:
                                  AppTextStyles.bodyMedium,
                            ),
                          ),
                          const Expanded(
                            child: Divider(
                              color: AppColors.border,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      const SocialLoginButtons(),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    Text(
                      'Don’t have an account?',
                      style: AppTextStyles.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () {
                        Get.toNamed(AppRoutes.signup);
                      },
                      child: const Text('Sign Up'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}