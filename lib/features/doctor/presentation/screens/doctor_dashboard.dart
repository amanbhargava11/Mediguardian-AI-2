import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';
import '../../controller/doctor_controller.dart';
import '../widgets/analytics_cards.dart';
import '../widgets/appointment_tile.dart';
import '../widgets/doctor_header.dart';
import 'appointments_screen.dart';
import 'doctor_profile_screen.dart';
import 'patient_summary_screen.dart';

class DoctorDashboard extends StatelessWidget {
  const DoctorDashboard({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller =
        Get.put(DoctorController());

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: AppGradients
              .softBackgroundGradient,
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                const DoctorHeader(),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Obx(
                      () => AnalyticsCards(
                        title:
                            'Appointments',
                        value: controller
                            .todayAppointments
                            .value
                            .toString(),
                        icon: Icons
                            .calendar_today,
                      ),
                    ),

                    const SizedBox(width: 18),

                    Obx(
                      () => AnalyticsCards(
                        title:
                            'Patients',
                        value: controller
                            .activePatients
                            .value
                            .toString(),
                        icon:
                            Icons.people,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 18),

                Obx(
                  () => AnalyticsCards(
                    title: 'Revenue',
                    value:
                        '\$${controller.revenue.value.toInt()}',
                    icon: Icons
                        .payments_rounded,
                  ),
                ),

                const SizedBox(height: 30),

                GlassCard(
                  child: Row(
                    children: [
                      const Icon(
                        Icons.warning,
                        color: Colors.orange,
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Text(
                          'AI Alert: 2 patients require urgent follow-up.',
                          style:
                              AppTextStyles
                                  .bodyLarge,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(
                            () =>
                                const AppointmentsScreen(),
                          );
                        },
                        child:
                            const Text(
                          'Appointments',
                        ),
                      ),
                    ),

                    const SizedBox(width: 18),

                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Get.to(
                            () =>
                                const DoctorProfileScreen(),
                          );
                        },
                        child:
                            const Text(
                          'Profile',
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Text(
                  'Today Schedule',
                  style:
                      AppTextStyles.titleLarge,
                ),

                const SizedBox(height: 20),

                Obx(
                  () => Column(
                    children:
                        controller
                            .appointments
                            .map(
                              (appointment) =>
                                  AppointmentTile(
                                patient:
                                    appointment[
                                        'patient'],
                                time:
                                    appointment[
                                        'time'],
                                status:
                                    appointment[
                                        'status'],
                                onTap: () {
                                  Get.to(
                                    () =>
                                        const PatientSummaryScreen(),
                                  );
                                },
                              ),
                            )
                            .toList(),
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