import 'package:flutter/material.dart';
import '../services/session.dart';
import '../theme/app_colors.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Session.instance,
      builder: (context, _) {
        final notes = Session.instance.notifications;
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
          ),
          body: notes.isEmpty
              ? const Center(child: Text("No outreach notifications yet."))
              : ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: notes.length,
                  itemBuilder: (context, index) {
                    final n = notes[index];
                    final unread =
                        (n['outreachOutcome'] ?? 'none') == 'sent' ||
                        (n['outreachOutcome'] ?? 'none') == 'none';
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            n['measureName']?.toString() ?? 'Care reminder',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimaryHeading,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Status ${n['status']} · ${n['outreachOutcome'] ?? 'none'}",
                            style: const TextStyle(
                              fontSize: 13,
                              height: 1.5,
                              color: AppColors.textSecondary,
                            ),
                          ),
                          if (n['lastOutreachAt'] != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              n['lastOutreachAt'].toString(),
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
