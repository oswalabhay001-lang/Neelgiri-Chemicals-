import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';
import 'visit_capture_screen.dart';

/// Today's route for a field salesperson — distance, scheduled time,
/// navigate/check-in actions. This is the mobile-first "client visit"
/// flow from the spec.
class VisitsScreen extends StatefulWidget {
  const VisitsScreen({super.key});

  @override
  State<VisitsScreen> createState() => _VisitsScreenState();
}

class _VisitsScreenState extends State<VisitsScreen> {
  @override
  Widget build(BuildContext context) {
    final visits = MockData.visits;
    final totalKm = visits.fold<double>(0, (sum, v) => sum + v.distanceKm);
    final done = visits.where((v) => v.status == 'done').length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Card(
            color: AppColors.petrol,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text("Today's Route", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                        const SizedBox(height: 4),
                        Text(
                          '${MockData.currentUser.scope} · ${visits.length} visits, ${totalKm.toStringAsFixed(0)} km',
                          style: const TextStyle(color: Colors.white70, fontSize: 11.5),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    children: [
                      Text('$done/${visits.length}', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
                      const Text('done', style: TextStyle(color: Colors.white70, fontSize: 10.5)),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SectionHeader(title: 'Visit list'),
          ...visits.map((v) => _VisitCard(visit: v)),
        ],
      ),
    );
  }
}

class _VisitCard extends StatefulWidget {
  final ClientVisit visit;
  const _VisitCard({required this.visit});

  @override
  State<_VisitCard> createState() => _VisitCardState();
}

class _VisitCardState extends State<_VisitCard> {
  Future<void> _checkIn() async {
    await Navigator.of(context).push(MaterialPageRoute(builder: (_) => VisitCaptureScreen(visit: widget.visit)));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final v = widget.visit;
    final isDone = v.status == 'done';
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(v.clientName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                      const SizedBox(height: 2),
                      Text(v.address, style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
                      const SizedBox(height: 2),
                      Text('${v.distanceKm.toStringAsFixed(0)} km away', style: TextStyle(fontSize: 11, color: AppColors.steel)),
                    ],
                  ),
                ),
                Text(v.scheduledTime, style: const TextStyle(fontFamily: 'monospace', fontSize: 12, color: AppColors.petrol, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 10),
            if (isDone)
              Row(
                children: [
                  const StatusPill(label: 'Visited', color: AppColors.green),
                  const SizedBox(width: 8),
                  Text('${v.checkInTime} – ${v.checkOutTime}', style: TextStyle(fontSize: 11, color: AppColors.steel)),
                ],
              )
            else
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.navigation_outlined, size: 16),
                      label: const Text('Navigate'),
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 10)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _checkIn,
                      icon: const Icon(Icons.login, size: 16),
                      label: const Text('Check In'),
                      style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 10)),
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
