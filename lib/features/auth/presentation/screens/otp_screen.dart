import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/buttons/primary_button.dart';
import '../../controller/auth_controller.dart';
import '../widgets/auth_header.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<TextEditingController> otpControllers =
        List.generate(4, (_) => TextEditingController());

    final List<FocusNode> focusNodes =
        List.generate(4, (_) => FocusNode());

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
                  title: 'Verify OTP',
                  subtitle: 'Enter the verification code sent to your number.',
                  icon: Icons.security_rounded,
                ),

                const SizedBox(height: 50),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    4,
                    (index) => _otpBox(
                      context: context,
                      index: index,
                      controller: otpControllers[index],
                      focusNode: focusNodes[index],
                      focusNodes: focusNodes,        // ← Passed here
                    ),
                  ),
                ),

                const SizedBox(height: 40),

                Obx(
                  () => Text(
                    'Resend OTP in ${controller.timer.value}s',
                    style: AppTextStyles.bodyMedium,
                  ),
                ),

                TextButton(
                  onPressed: controller.resendOtp,
                  child: const Text('Resend OTP'),
                ),

                const Spacer(),

                PrimaryButton(
                  text: 'Verify & Continue',
                  icon: Icons.check_rounded,
                  onPressed: () {
                    String otp = otpControllers.map((e) => e.text).join();
                    print("Entered OTP: $otp");
                    controller.verifyOtp();
                  },
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Updated _otpBox method
  Widget _otpBox({
    required BuildContext context,
    required int index,
    required TextEditingController controller,
    required FocusNode focusNode,
    required List<FocusNode> focusNodes,
  }) {
    return Container(
      width: 65,
      height: 70,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        focusNode: focusNode,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: AppTextStyles.titleLarge.copyWith(
          color: Colors.black,
          fontWeight: FontWeight.bold,
        ),
        decoration: const InputDecoration(
          counterText: '',
          border: InputBorder.none,
        ),
        onChanged: (value) {
          if (value.isNotEmpty && index < 3) {
            FocusScope.of(context).requestFocus(focusNodes[index + 1]);
          } else if (value.isEmpty && index > 0) {
            FocusScope.of(context).requestFocus(focusNodes[index - 1]);
          } else if (value.isNotEmpty && index == 3) {
            FocusScope.of(context).unfocus();
          }
        },
      ),
    );
  }
}