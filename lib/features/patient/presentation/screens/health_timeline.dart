import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/patient_controller.dart';

class HealthTimelineScreen extends StatelessWidget {
  const HealthTimelineScreen({super.key});

  IconData _icon(String icon) {
    switch (icon) {
      case 'favorite':
        return Icons.favorite_rounded;
      case 'medication':
        return Icons.medication_rounded;
      default:
        return Icons.self_improvement_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PatientController());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients.softBackgroundGradient,
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Health Timeline',
                  style:
                      AppTextStyles.headlineMedium,
                ),

                const SizedBox(height: 30),

                Expanded(
                  child: Obx(
                    () => ListView.separated(
                      itemCount:
                          controller.timeline.length,
                      separatorBuilder:
                          (_, __) =>
                              const SizedBox(
                        height: 18,
                      ),
                      itemBuilder: (context, index) {
                        final item = controller
                            .timeline[index];

                        return GlassCard(
                          child: Row(
                            children: [
                              Container(
                                width: 58,
                                height: 58,
                                decoration:
                                    BoxDecoration(
                                  shape:
                                      BoxShape.circle,
                                  color: Colors.white
                                      .withOpacity(
                                    0.5,
                                  ),
                                ),
                                child: Icon(
                                  _icon(
                                    item['icon'],
                                  ),
                                ),
                              ),

                              const SizedBox(
                                width: 18,
                              ),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                  children: [
                                    Text(
                                      item['title'],
                                      style:
                                          AppTextStyles
                                              .titleMedium,
                                    ),
                                    const SizedBox(
                                      height: 6,
                                    ),
                                    Text(
                                      item['time'],
                                      style:
                                          AppTextStyles
                                              .bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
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