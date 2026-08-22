import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/star_quality_app_bar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> visits = const [
    {
      "hospital": "Apollo Hospital",
      "department": "General Medicine",
      "doctor": "Dr. Arun Kumar",
      "date": "20 Aug 2026",
    },
    {
      "hospital": "MGM Healthcare",
      "department": "Cardiology",
      "doctor": "Dr. Priya",
      "date": "12 Aug 2026",
    },
    {
      "hospital": "MIOT International",
      "department": "Orthopedics",
      "doctor": "Dr. Ravi",
      "date": "05 Aug 2026",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgMain,
      appBar: const StarQualityAppBar(),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Welcome Card
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(22),

              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryTeal, AppColors.darkTeal],
                ),

                borderRadius: BorderRadius.circular(20),
              ),

              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    "Good morning, Sushmidha 👋",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "Let's stay on top of your health.",
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // Quick Status
            Row(
              children: [
                Expanded(
                  child: statusCard(
                    icon: Icons.assignment_outlined,
                    title: "Follow-ups",
                    value: "2",
                    subtitle: "Pending",
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: statusCard(
                    icon: Icons.check_circle_outline,
                    title: "Adherence",
                    value: "85%",
                    subtitle: "On track",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 28),

            const Text(
              "Recent Hospital Visits",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimaryHeading,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "Your latest healthcare activity",
              style: TextStyle(color: AppColors.textSecondary),
            ),

            const SizedBox(height: 16),

            ...visits.map(
              (visit) => Container(
                margin: const EdgeInsets.only(bottom: 12),

                padding: const EdgeInsets.all(16),

                decoration: BoxDecoration(
                  color: AppColors.bgCard,

                  borderRadius: BorderRadius.circular(16),

                  border: Border.all(color: AppColors.borderStandard),
                ),

                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,

                      decoration: BoxDecoration(
                        color: AppColors.lightTeal,

                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: const Icon(
                        Icons.local_hospital_outlined,
                        color: AppColors.primaryTeal,
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            visit["hospital"]!,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: AppColors.textPrimaryHeading,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            visit["department"]!,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                            ),
                          ),

                          const SizedBox(height: 3),

                          Text(
                            "${visit["doctor"]!} • ${visit["date"]!}",
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(
                      Icons.chevron_right,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget statusCard({
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: AppColors.bgCard,

        borderRadius: BorderRadius.circular(16),

        border: Border.all(color: AppColors.borderStandard),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(icon, color: AppColors.primaryTeal, size: 25),

          const SizedBox(height: 12),

          Text(
            title,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),

          const SizedBox(height: 4),

          Row(
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimaryHeading,
                ),
              ),

              const SizedBox(width: 5),

              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
