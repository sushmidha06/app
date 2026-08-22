import 'package:flutter/material.dart';
import '../services/session.dart';
import '../theme/app_colors.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool saving = false;

  static final RegExp _encodedLike = RegExp(r'^[A-Za-z0-9+/=_-]{24,}$');

  String _cleanValue(dynamic value, {String fallback = '—'}) {
    if (value == null) return fallback;
    final text = value.toString().trim();
    if (text.isEmpty) return fallback;
    if (_encodedLike.hasMatch(text) && !text.contains(' ')) {
      return 'Not available yet';
    }
    return text;
  }

  Future<void> _editProfile() async {
    final user = Session.instance.user ?? {};
    final member = Session.instance.member ?? <String, dynamic>{};

    final nameCtrl = TextEditingController(
      text: _cleanValue(member['name'] ?? user['name'], fallback: ''),
    );
    final genderCtrl = TextEditingController(
      text: _cleanValue(member['gender'], fallback: ''),
    );
    final countyCtrl = TextEditingController(
      text: _cleanValue(member['county'], fallback: ''),
    );
    final pcpCtrl = TextEditingController(
      text: _cleanValue(member['pcp'], fallback: ''),
    );

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Edit profile'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  decoration: const InputDecoration(labelText: 'Name'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: genderCtrl,
                  decoration: const InputDecoration(labelText: 'Gender'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: countyCtrl,
                  decoration: const InputDecoration(labelText: 'County'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: pcpCtrl,
                  decoration: const InputDecoration(labelText: 'PCP'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('Save'),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;

    setState(() => saving = true);
    try {
      await Session.instance.updateLocalProfile(
        name: nameCtrl.text,
        gender: genderCtrl.text,
        county: countyCtrl.text,
        pcp: pcpCtrl.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Profile updated locally.')));
    } finally {
      if (mounted) setState(() => saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Session.instance,
      builder: (context, _) {
        final user = Session.instance.user ?? {};
        final member = Session.instance.member ?? <String, dynamic>{};
        final memberName = _cleanValue(member['name'], fallback: '');
        final userName = _cleanValue(user['name'], fallback: '');
        final name = memberName.isNotEmpty && memberName != 'Not available yet'
            ? memberName
            : (userName.isNotEmpty ? userName : 'Member');
        final memberId = _cleanValue(member['id'] ?? user['memberId']);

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
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: saving ? null : _editProfile,
                        icon: const Icon(Icons.edit_outlined),
                        label: Text(saving ? 'Saving...' : 'Edit'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                profileItem(
                  Icons.email_outlined,
                  "Email",
                  _cleanValue(user['email']),
                ),
                profileItem(
                  Icons.person_outline,
                  "Gender",
                  _cleanValue(member['gender']),
                ),
                profileItem(
                  Icons.place_outlined,
                  "County",
                  _cleanValue(member['county']),
                ),
                profileItem(
                  Icons.medical_services_outlined,
                  "PCP",
                  _cleanValue(member['pcp']),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: OutlinedButton.icon(
                    onPressed: () => Session.instance.logout(),
                    icon: const Icon(
                      Icons.logout,
                      color: AppColors.statusCritical,
                    ),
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
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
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
