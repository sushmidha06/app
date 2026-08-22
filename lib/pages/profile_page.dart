import 'package:flutter/material.dart';
import '../services/session.dart';
import '../theme/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Session.instance,
      builder: (context, _) {
        final user = Session.instance.user ?? {};
        final member = Session.instance.portal?['member'] as Map<String, dynamic>? ?? {};
        final name = member['name'] ?? user['name'] ?? 'Member';
        final memberId = member['id'] ?? user['memberId'] ?? '—';

        return Scaffold(
          backgroundColor: AppColors.bgMain,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: const Text(
              "My Profile",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.bgCard,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.borderStandard),
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 90,
                        height: 90,
                        decoration: const BoxDecoration(
                          color: AppColors.lightTeal,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.person_outline,
                          size: 50,
                          color: AppColors.primaryTeal,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        name.toString(),
                        style: const TextStyle(
                          fontSize: 23,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimaryHeading,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Member ID: $memberId",
                        style: const TextStyle(color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                profileItem(Icons.email_outlined, "Email", user['email']?.toString() ?? '—'),
                profileItem(Icons.person_outline, "Gender", member['gender']?.toString() ?? '—'),
                profileItem(Icons.place_outlined, "County", member['county']?.toString() ?? '—'),
                profileItem(
                  Icons.medical_services_outlined,
                  "PCP",
                  member['pcp']?.toString() ?? '—',
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton.icon(
                    onPressed: () => Session.instance.logout(),
                    icon: const Icon(Icons.logout, color: AppColors.statusCritical),
                    label: const Text(
                      "Sign out",
                      style: TextStyle(
                        color: AppColors.statusCritical,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget profileItem(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderStandard),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.lightTeal,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: AppColors.primaryTeal),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimaryBody,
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
