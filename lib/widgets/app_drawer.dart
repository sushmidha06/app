import 'package:flutter/material.dart';
import '../pages/home_page.dart';
import '../pages/profile_page.dart';
import '../pages/login_page.dart';
import '../theme/app_colors.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.bgSidebar,

      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(
              20,
              55,
              20,
              25,
            ),

            decoration: const BoxDecoration(
              color: AppColors.primaryTeal,
            ),

            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white,

                  child: Icon(
                    Icons.person,
                    size: 35,
                    color: AppColors.primaryTeal,
                  ),
                ),

                SizedBox(height: 15),

                Text(
                  "Patient App",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  "Patient Portal",
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 12),

          _drawerItem(
            context,
            icon: Icons.home_outlined,
            title: "Home",
            page: const HomePage(),
          ),

          _drawerItem(
            context,
            icon: Icons.person_outline,
            title: "Profile",
            page: const ProfilePage(),
          ),

          const Spacer(),

          const Divider(
            color: AppColors.borderStandard,
          ),

          ListTile(
            leading: const Icon(
              Icons.logout,
              color: AppColors.statusCritical,
            ),

            title: const Text(
              "Logout",
              style: TextStyle(
                color: AppColors.statusCritical,
                fontWeight: FontWeight.w600,
              ),
            ),

            onTap: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginPage(),
                ),
                (route) => false,
              );
            },
          ),

          const SizedBox(height: 15),
        ],
      ),
    );
  }

  Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Widget page,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: AppColors.primaryTeal,
      ),

      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.textPrimaryBody,
          fontWeight: FontWeight.w500,
        ),
      ),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
      ),

      onTap: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => page,
          ),
        );
      },
    );
  }
}