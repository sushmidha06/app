import 'package:flutter/material.dart';
import '../services/session.dart';
import '../theme/app_colors.dart';

class FollowUpPage extends StatefulWidget {
  const FollowUpPage({super.key});

  @override
  State<FollowUpPage> createState() => _FollowUpPageState();
}

class _FollowUpPageState extends State<FollowUpPage> {
  String? busyId;

  List<Map<String, dynamic>> get _openGaps {
    final gaps = Session.instance.gaps;
    return gaps
        .where(
          (g) => g['status'] == 'Open' || g['status'] == 'PendingVerification',
        )
        .toList();
  }

  Future<void> _act(String gapId, String outcome) async {
    setState(() => busyId = gapId);
    try {
      await Session.instance.recordOutcome(gapId, outcome);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Recorded: $outcome')));
    } catch (err) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(err.toString())));
    } finally {
      if (mounted) setState(() => busyId = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Session.instance,
      builder: (context, _) {
        final items = _openGaps;
        return Scaffold(
          backgroundColor: AppColors.bgMain,
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: const Text(
              "Follow-up Plan",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.lightTeal,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Row(
                  children: [
                    Icon(
                      Icons.health_and_safety_outlined,
                      size: 35,
                      color: AppColors.primaryTeal,
                    ),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Your care plan",
                            style: TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimaryHeading,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Accept, schedule, or decline outreach. Your care manager then verifies against records.",
                            style: TextStyle(
                              fontSize: 13,
                              color: AppColors.textSecondary,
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
                "Pending activities",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimaryHeading,
                ),
              ),
              const SizedBox(height: 18),
              if (items.isEmpty)
                const Text("No open follow-ups. Check Home for closed gaps."),
              ...items.map(_card),
            ],
          ),
        );
      },
    );
  }

  Widget _card(Map<String, dynamic> item) {
    final id = item['id']?.toString() ?? '';
    final busy = busyId == id;
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: AppColors.borderStandard),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item['measureName']?.toString() ?? 'Care gap',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimaryHeading,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            "${item['status']} · ${item['outreachOutcome'] ?? 'none'} · due ${item['dueDate'] ?? '—'}",
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
          const SizedBox(height: 12),
          if (busy)
            const LinearProgressIndicator()
          else
            Wrap(
              spacing: 8,
              children: [
                OutlinedButton(
                  onPressed: () => _act(id, 'accepted'),
                  child: const Text('Accept'),
                ),
                OutlinedButton(
                  onPressed: () => _act(id, 'scheduled'),
                  child: const Text('Schedule'),
                ),
                OutlinedButton(
                  onPressed: () => _act(id, 'declined'),
                  child: const Text('Decline'),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
