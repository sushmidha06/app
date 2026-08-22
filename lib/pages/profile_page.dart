import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.bgMain,

      appBar: AppBar(
        automaticallyImplyLeading: false,

        title: const Text(
          "My Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(

        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            // Profile Header
            Container(
              width: double.infinity,

              padding: const EdgeInsets.all(24),

              decoration: BoxDecoration(
                color: AppColors.bgCard,

                borderRadius:
                    BorderRadius.circular(18),

                border: Border.all(
                  color:
                      AppColors.borderStandard,
                ),
              ),

              child: Column(
                children: [

                  Container(
                    width: 90,
                    height: 90,

                    decoration:
                        const BoxDecoration(
                      color:
                          AppColors.lightTeal,
                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.person_outline,
                      size: 50,
                      color:
                          AppColors.primaryTeal,
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Text(
                    "Sushmidha",
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight:
                          FontWeight.bold,
                      color:
                          AppColors.textPrimaryHeading,
                    ),
                  ),

                  const SizedBox(height: 4),

                  const Text(
                    "Patient ID: PAT-001",
                    style: TextStyle(
                      color:
                          AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            profileItem(
              Icons.email_outlined,
              "Email",
              "patient@gmail.com",
            ),

            profileItem(
              Icons.phone_outlined,
              "Phone",
              "+91 9876543210",
            ),

            profileItem(
              Icons.calendar_today_outlined,
              "Date of Birth",
              "01 June 2006",
            ),

            profileItem(
              Icons.person_outline,
              "Gender",
              "Female",
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: OutlinedButton.icon(
                onPressed: () {},

                icon: const Icon(
                  Icons.edit_outlined,
                  color:
                      AppColors.primaryTeal,
                ),

                label: const Text(
                  "Edit Profile",
                  style: TextStyle(
                    color:
                        AppColors.primaryTeal,
                    fontWeight:
                        FontWeight.w600,
                  ),
                ),

                style:
                    OutlinedButton.styleFrom(
                  side: const BorderSide(
                    color:
                        AppColors.primaryTeal,
                  ),

                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                            10),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget profileItem(
    IconData icon,
    String title,
    String value,
  ) {

    return Container(

      margin:
          const EdgeInsets.only(bottom: 12),

      padding:
          const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: AppColors.bgCard,

        borderRadius:
            BorderRadius.circular(14),

        border: Border.all(
          color: AppColors.borderStandard,
        ),
      ),

      child: Row(
        children: [

          Container(
            padding:
                const EdgeInsets.all(10),

            decoration: BoxDecoration(
              color:
                  AppColors.lightTeal,

              borderRadius:
                  BorderRadius.circular(10),
            ),

            child: Icon(
              icon,
              color:
                  AppColors.primaryTeal,
            ),
          ),

          const SizedBox(width: 14),

          Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  color:
                      AppColors.textSecondary,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight:
                      FontWeight.w600,
                  color:
                      AppColors.textPrimaryBody,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}