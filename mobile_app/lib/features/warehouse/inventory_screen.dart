import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Live stock view — current/reserved/available/incoming quantities per
/// item with min/max reorder bounds, synced (per the spec) from a Google
/// Sheet every 30 seconds so warehouse staff never enter stock manually.
class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  String _warehouse = 'All';

  @override
  Widget build(BuildContext context) {
    final items = _warehouse == 'All'
        ? MockData.inventory
        : MockData.inventory.where((i) => i.warehouse == _warehouse).toList();

    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              children: [
                const Icon(Icons.sync, size: 14, color: AppColors.green),
                const SizedBox(width: 6),
                Text('Synced from Google Sheets · 12s ago', style: TextStyle(fontSize: 11, color: AppColors.steel)),
              ],
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: FilterChipsRow(
              options: ['All', ...MockData.warehouses],
              selected: _warehouse,
              onSelected: (v) => setState(() => _warehouse = v),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) => _InventoryCard(item: items[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _InventoryCard extends StatelessWidget {
  final InventoryItem item;
  const _InventoryCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final ratio = (item.currentQty / item.maxStock).clamp(0.0, 1.0);
    final barColor = item.isLow ? AppColors.red : item.isOverstock ? AppColors.amber : AppColors.green;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${item.material} · ${item.grade}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                      const SizedBox(height: 2),
                      Text('${item.code} · ${item.warehouse}', style: TextStyle(fontSize: 11, color: AppColors.steel)),
                    ],
                  ),
                ),
                if (item.isLow) const StatusPill(label: 'Reorder Now', color: AppColors.red)
                else if (item.isOverstock) const StatusPill(label: 'Overstock', color: AppColors.amber)
                else const StatusPill(label: 'Healthy', color: AppColors.green),
              ],
            ),
            const SizedBox(height: 12),
            ProgressBar(value: ratio, color: barColor),
            const SizedBox(height: 10),
            Row(
              children: [
                _metric('Available', '${item.availableQty.toInt()} ${item.unit}'),
                _metric('Reserved', '${item.reservedQty.toInt()} ${item.unit}'),
                _metric('Incoming', '${item.incomingQty.toInt()} ${item.unit}'),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              'Min ${item.minStock.toInt()} · Max ${item.maxStock.toInt()} ${item.unit}',
              style: TextStyle(fontSize: 11, color: AppColors.steel),
            ),
          ],
        ),
      ),
    );
  }

  Widget _metric(String label, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: TextStyle(fontSize: 10.5, color: AppColors.steel)),
          Text(value, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, fontFamily: 'monospace')),
        ],
      ),
    );
  }
}
