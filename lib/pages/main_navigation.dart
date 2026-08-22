import 'package:flutter/material.dart';

import 'follow_up_page.dart';
import 'home_page.dart';
import 'profile_page.dart';
import '../theme/app_colors.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int currentIndex = 1;

  final List<Widget> pages = const [FollowUpPage(), HomePage(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: currentIndex, children: pages),

      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,

        backgroundColor: AppColors.bgCard,

        indicatorColor: AppColors.lightTeal,

        height: 70,

        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),

            selectedIcon: Icon(Icons.assignment, color: AppColors.primaryTeal),

            label: "Follow-up Plan",
          ),

          NavigationDestination(
            icon: Icon(Icons.home_outlined),

            selectedIcon: Icon(Icons.home, color: AppColors.primaryTeal),

            label: "Home",
          ),

          NavigationDestination(
            icon: Icon(Icons.person_outline),

            selectedIcon: Icon(Icons.person, color: AppColors.primaryTeal),

            label: "Profile",
          ),
        ],
      ),
    );
  }
}
