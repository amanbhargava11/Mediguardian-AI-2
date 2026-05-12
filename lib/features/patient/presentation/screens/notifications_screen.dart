import 'package:flutter/material.dart';

import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../shared/widgets/cards/glass_card.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = [
      'Medication reminder at 08:00 PM',
      'AI generated weekly health report',
      'Doctor appointment tomorrow',
      'Water intake goal pending',
    ];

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
                  'Notifications',
                  style:
                      AppTextStyles.headlineMedium,
                ),

                const SizedBox(height: 30),

                Expanded(
                  child: ListView.separated(
                    itemCount:
                        notifications.length,
                    separatorBuilder:
                        (_, __) =>
                            const SizedBox(
                      height: 18,
                    ),
                    itemBuilder: (context, index) {
                      return GlassCard(
                        child: Row(
                          children: [
                            const Icon(
                              Icons.notifications_active,
                            ),

                            const SizedBox(
                              width: 16,
                            ),

                            Expanded(
                              child: Text(
                                notifications[
                                    index],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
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