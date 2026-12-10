import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Vendor management — profile, products supplied, payment terms, and a
/// quick performance read (rating, on-time delivery %) for the purchase
/// team to decide where to place the next PO.
class VendorsScreen extends StatelessWidget {
  const VendorsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: MockData.vendors.map((v) => _VendorCard(vendor: v)).toList(),
      ),
    );
  }
}

class _VendorCard extends StatelessWidget {
  final Vendor vendor;
  const _VendorCard({required this.vendor});

  Color get _ratingColor => vendor.rating >= 4.5 ? AppColors.green : vendor.rating >= 4.0 ? AppColors.amber : AppColors.red;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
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
                      Text(vendor.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                      const SizedBox(height: 2),
                      Text(vendor.address, style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(color: _ratingColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    children: [
                      Icon(Icons.star, size: 13, color: _ratingColor),
                      const SizedBox(width: 2),
                      Text(vendor.rating.toStringAsFixed(1), style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: _ratingColor)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(spacing: 6, runSpacing: 6, children: vendor.products.map((p) => Chip(label: Text(p), visualDensity: VisualDensity.compact)).toList()),
            const SizedBox(height: 10),
            Row(
              children: [
                _infoChip(Icons.schedule, '${vendor.onTimePercent}% on-time'),
                const SizedBox(width: 10),
                _infoChip(Icons.payments_outlined, vendor.paymentTerms),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.call_outlined, size: 14, color: AppColors.steel),
                const SizedBox(width: 6),
                Text(vendor.phone, style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
                const SizedBox(width: 16),
                Icon(Icons.mail_outline, size: 14, color: AppColors.steel),
                const SizedBox(width: 6),
                Expanded(child: Text(vendor.email, style: TextStyle(fontSize: 11.5, color: AppColors.steel), overflow: TextOverflow.ellipsis)),
              ],
            ),
            const SizedBox(height: 2),
            Text('GST: ${vendor.gst}', style: TextStyle(fontSize: 10.5, color: AppColors.steel, fontFamily: 'monospace')),
          ],
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: AppColors.steel),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 11.5)),
      ],
    );
  }
}
