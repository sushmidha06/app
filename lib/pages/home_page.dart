import 'package:flutter/material.dart';
import '../services/session.dart';
import '../theme/app_colors.dart';
import '../widgets/star_quality_app_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? error;
  bool loading = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      await Session.instance.refreshPortal();
    } catch (err) {
      error = err.toString();
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Session.instance,
      builder: (context, _) {
        final member = Session.instance.member;
        final gaps = Session.instance.gaps;
        final openCount = Session.instance.openGapCount;
        final history = Session.instance.contactHistory;
        final name = Session.instance.displayName.split(' ').first;

        return Scaffold(
          backgroundColor: AppColors.bgMain,
          appBar: const StarQualityAppBar(),
          body: RefreshIndicator(
            onRefresh: _load,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primaryTeal, AppColors.darkTeal],
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Hello, $name",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          member == null
                              ? "Sign in to see your care gaps."
                              : "Your plan is Sunrise Medicare Advantage.",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (error != null) ...[
                    const SizedBox(height: 12),
                    Text(error!, style: const TextStyle(color: Colors.red)),
                  ],
                  const SizedBox(height: 25),
                  Row(
                    children: [
                      Expanded(
                        child: statusCard(
                          icon: Icons.assignment_outlined,
                          title: "Open gaps",
                          value: "$openCount",
                          subtitle: "Need action",
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: statusCard(
                          icon: Icons.check_circle_outline,
                          title: "Closed / other",
                          value:
                              "${gaps.length - openCount.clamp(0, gaps.length)}",
                          subtitle: "On file",
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    "Your care gaps",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimaryHeading,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "Same records your care manager sees",
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 16),
                  if (loading && gaps.isEmpty)
                    const Center(child: CircularProgressIndicator()),
                  if (!loading && gaps.isEmpty)
                    const Text("No gaps on your record yet."),
                  ...gaps.map((gap) => _gapTile(gap)),
                  if (history.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    const Text(
                      "Recent outreach",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textPrimaryHeading,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ...history.take(5).map((item) {
                      final row = item;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          "${row['date'] ?? ''} · ${row['channel'] ?? ''} · ${row['outcome'] ?? ''}",
                          style: const TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 13,
                          ),
                        ),
                      );
                    }),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _gapTile(Map<String, dynamic> gap) {
    return Container(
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
              Icons.health_and_safety_outlined,
              color: AppColors.primaryTeal,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  gap['measureName']?.toString() ?? 'Care gap',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.textPrimaryHeading,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "${gap['status'] ?? ''} · due ${gap['dueDate'] ?? '—'}",
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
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
