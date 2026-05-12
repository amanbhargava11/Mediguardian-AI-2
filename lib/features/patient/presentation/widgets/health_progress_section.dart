import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/patient_controller.dart';

class HealthProgressSection extends StatelessWidget {
  const HealthProgressSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<PatientController>();

    return Row(
      children: [
        Expanded(
          child: GlassCard(
            child: Column(
              children: [
                const Icon(
                  Icons.favorite_rounded,
                  color: AppColors.primary,
                  size: 36,
                ),

                const SizedBox(height: 18),

                Text(
                  'Heart Rate',
                  style: AppTextStyles.bodyMedium,
                ),

                const SizedBox(height: 8),

                Text(
                  '76 BPM',
                  style: AppTextStyles.titleLarge,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 18),

        Expanded(
          child: GlassCard(
            child: Column(
              children: [
                const Icon(
                  Icons.water_drop_rounded,
                  color: AppColors.primary,
                  size: 36,
                ),

                const SizedBox(height: 18),

                Text(
                  'Water Intake',
                  style: AppTextStyles.bodyMedium,
                ),

                const SizedBox(height: 12),

                Obx(
                  () => LinearProgressIndicator(
                    value:
                        controller.waterProgress.value,
                    backgroundColor:
                        AppColors.border,
                    color: AppColors.primary,
                    minHeight: 8,
                    borderRadius:
                        BorderRadius.circular(20),
                  ),
                ),

                const SizedBox(height: 12),

                Obx(
                  () => Text(
                    '${(controller.waterProgress.value * 100).toInt()}%',
                    style:
                        AppTextStyles.titleMedium,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}