import 'package:flutter/material.dart';

import '../pages/notification_page.dart';
import '../theme/app_colors.dart';

class StarQualityAppBar extends StatelessWidget implements PreferredSizeWidget {
  const StarQualityAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      title: const Text(
        'Star Quality',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      ),
      actions: [
        IconButton(
          tooltip: 'Notifications',
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const NotificationPage()),
            );
          },
          icon: const Icon(Icons.notifications_none_rounded),
          color: AppColors.primaryTeal,
        ),
        const SizedBox(width: 8),
      ],
    );
  }
}
