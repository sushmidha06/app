import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class FollowUpPage extends StatelessWidget {
  const FollowUpPage({super.key});

  final List<Map<String, dynamic>> followUps = const [

    {
      "type": "screening",
      "title": "Annual Health Screening",
      "description":
          "Your annual health screening is due. Completing it can help keep your health information up to date.",
      "status": "Pending",
      "date": "Due by 30 Aug 2026",
    },

    {
      "type": "medication",
      "title": "Medication Adherence",
      "description":
          "Please continue following your prescribed medication schedule and avoid missing doses.",
      "status": "Needs Attention",
      "date": "Review this week",
    },

    {
      "type": "followup",
      "title": "Doctor Follow-up",
      "description":
          "A follow-up consultation is recommended based on your recent healthcare activity.",
      "status": "Due Soon",
      "date": "Before 05 Sep 2026",
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.bgMain,

      appBar: AppBar(
        automaticallyImplyLeading: false,

        title: const Text(
          "Follow-up Plan",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            // Header
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: AppColors.lightTeal,

                borderRadius:
                    BorderRadius.circular(18),
              ),

              child: const Row(
                children: [

                  Icon(
                    Icons.health_and_safety_outlined,
                    size: 35,
                    color:
                        AppColors.primaryTeal,
                  ),

                  SizedBox(width: 14),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          "Your care plan",
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight:
                                FontWeight.bold,
                            color: AppColors
                                .textPrimaryHeading,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "A few activities need your attention.",
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors
                                .textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 28),

            const Text(
              "Pending Activities",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color:
                    AppColors.textPrimaryHeading,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              "Please review the following activities.",
              style: TextStyle(
                color: AppColors.textSecondary,
              ),
            ),

            const SizedBox(height: 18),

            ...followUps.map(
              (item) => followUpCard(
                context,
                item,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget followUpCard(
    BuildContext context,
    Map<String, dynamic> item,
  ) {

    IconData icon;

    if (item["type"] == "screening") {
      icon = Icons.fact_check_outlined;
    } else if (item["type"] == "medication") {
      icon = Icons.medication_outlined;
    } else {
      icon = Icons.calendar_month_outlined;
    }

    return Container(

      margin:
          const EdgeInsets.only(bottom: 15),

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: AppColors.bgCard,

        borderRadius:
            BorderRadius.circular(17),

        border: Border.all(
          color: AppColors.borderStandard,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Row(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              Container(
                width: 48,
                height: 48,

                decoration: BoxDecoration(
                  color: AppColors.lightTeal,

                  borderRadius:
                      BorderRadius.circular(12),
                ),

                child: Icon(
                  icon,
                  color: AppColors.primaryTeal,
                  size: 25,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(
                      item["title"],
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight:
                            FontWeight.bold,
                        color: AppColors
                            .textPrimaryHeading,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),

                      decoration: BoxDecoration(
                        color:
                            AppColors.veryLightTeal,

                        borderRadius:
                            BorderRadius.circular(20),
                      ),

                      child: Text(
                        item["status"],
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight:
                              FontWeight.w600,
                          color:
                              AppColors.primaryTeal,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Text(
            item["description"],
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [

              const Icon(
                Icons.schedule_outlined,
                size: 17,
                color: AppColors.textSecondary,
              ),

              const SizedBox(width: 6),

              Text(
                item["date"],
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
              ),

              const Spacer(),

              TextButton(
                onPressed: () {
                  // Open activity details
                },

                child: const Text(
                  "View Details",
                  style: TextStyle(
                    color: AppColors.primaryTeal,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}