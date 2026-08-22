import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  final List<Map<String, dynamic>> notifications = const [
    {
      "icon": Icons.fact_check_outlined,
      "title": "Screening Reminder",
      "message":
          "Your annual health screening is due. When convenient, please consider completing it to keep your health information up to date.",
      "time": "Today",
      "unread": true,
    },
    {
      "icon": Icons.medication_outlined,
      "title": "Medication Reminder",
      "message":
          "Please remember to follow your prescribed medication schedule regularly.",
      "time": "Yesterday",
      "unread": true,
    },
    {
      "icon": Icons.calendar_month_outlined,
      "title": "Follow-up Reminder",
      "message":
          "A follow-up consultation is recommended. Please consider scheduling an appointment at your convenience.",
      "time": "2 days ago",
      "unread": false,
    },
    {
      "icon": Icons.favorite_outline,
      "title": "Health Update",
      "message":
          "Your recent health information has been reviewed. Please check your follow-up plan for any recommended activities.",
      "time": "5 days ago",
      "unread": false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgMain,

      appBar: AppBar(
        backgroundColor: AppColors.bgCard,

        title: const Text(
          "Notifications",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimaryHeading,
          ),
        ),

        actions: [
          TextButton(
            onPressed: () {
              // Mark all as read
            },
            child: const Text(
              "Mark all read",
              style: TextStyle(
                color: AppColors.primaryTeal,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),

        itemCount: notifications.length,

        itemBuilder: (context, index) {
          final notification = notifications[index];

          return notificationCard(
            context,
            notification,
          );
        },
      ),
    );
  }

  Widget notificationCard(
    BuildContext context,
    Map<String, dynamic> notification,
  ) {
    final bool unread = notification["unread"];

    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: unread
            ? AppColors.veryLightTeal
            : AppColors.bgCard,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(
          color: unread
              ? AppColors.primaryTeal
              : AppColors.borderStandard,
        ),
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            width: 48,
            height: 48,

            decoration: BoxDecoration(
              color: AppColors.lightTeal,
              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(
              notification["icon"],
              color: AppColors.primaryTeal,
              size: 24,
            ),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        notification["title"],
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimaryHeading,
                        ),
                      ),
                    ),

                    if (unread)
                      Container(
                        width: 8,
                        height: 8,

                        decoration: const BoxDecoration(
                          color: AppColors.primaryTeal,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 6),

                Text(
                  notification["message"],
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  notification["time"],
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}