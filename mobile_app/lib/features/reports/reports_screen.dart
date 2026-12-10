import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Reports & Analytics — sales / warehouse / purchase tabs, each with
/// the metrics the spec lists. Rendered with the same lightweight
/// progress-bar visual language used in the dashboards (no chart
/// dependency needed for a UI/UX pass).
class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  int _tab = 0;
  static const _tabs = ['Sales', 'Warehouse', 'Purchase'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reports & Analytics')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: FilterChipsRow(options: _tabs, selected: _tabs[_tab], onSelected: (v) => setState(() => _tab = _tabs.indexOf(v))),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                children: switch (_tab) {
                  0 => _salesReport(),
                  1 => _warehouseReport(),
                  _ => _purchaseReport(),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _salesReport() {
    return [
      const _MetricBar(label: 'Orders', value: '184 this month', ratio: 0.72),
      const _MetricBar(label: 'Visits', value: '96 this month', ratio: 0.8),
      const _MetricBar(label: 'Revenue', value: '₹18.4L of ₹27L target', ratio: 0.68, color: AppColors.green),
      const _MetricBar(label: 'Lead conversion', value: '34%', ratio: 0.34, color: AppColors.blue),
      const SectionHeader(title: 'Lead report', hint: 'by source'),
      const _SourceRow(label: 'IndiaMART', count: 18, ratio: 0.45),
      const _SourceRow(label: 'TradeIndia', count: 9, ratio: 0.23),
      const _SourceRow(label: 'WhatsApp', count: 7, ratio: 0.18),
      const _SourceRow(label: 'Website', count: 6, ratio: 0.14),
    ];
  }

  List<Widget> _warehouseReport() {
    return [
      const _MetricBar(label: 'Avg. processing time', value: '6.4 hrs / order', ratio: 0.55, color: AppColors.blue),
      const _MetricBar(label: 'On-time dispatch', value: '91%', ratio: 0.91, color: AppColors.green),
      const _MetricBar(label: 'Orders pending > 24h', value: '4 orders', ratio: 0.12, color: AppColors.red),
      const SectionHeader(title: 'Dispatch performance', hint: 'by warehouse'),
      const _SourceRow(label: 'Mumbai WH-1 (Bhiwandi)', count: 42, ratio: 0.58),
      const _SourceRow(label: 'Vapi WH-2', count: 21, ratio: 0.29),
      const _SourceRow(label: 'Chennai WH-3', count: 9, ratio: 0.13),
    ];
  }

  List<Widget> _purchaseReport() {
    return [
      const _MetricBar(label: 'Monthly purchase', value: '₹41.2L', ratio: 0.78, color: AppColors.amber),
      const _MetricBar(label: 'Vendor on-time delivery', value: '88% avg', ratio: 0.88, color: AppColors.green),
      const _MetricBar(label: 'Material consumption', value: '18.4 MT this month', ratio: 0.64, color: AppColors.blue),
      const SectionHeader(title: 'Vendor performance'),
      const _SourceRow(label: 'Konkan Chemicals', count: 98, ratio: 0.98, suffix: '% on-time'),
      const _SourceRow(label: 'Ashoka Minerals', count: 94, ratio: 0.94, suffix: '% on-time'),
      const _SourceRow(label: 'Global Pigment Traders', count: 81, ratio: 0.81, suffix: '% on-time'),
    ];
  }
}

class _MetricBar extends StatelessWidget {
  final String label;
  final String value;
  final double ratio;
  final Color? color;
  const _MetricBar({required this.label, required this.value, required this.ratio, this.color});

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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(label, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600)),
                Text(value, style: const TextStyle(fontSize: 12.5, fontFamily: 'monospace')),
              ],
            ),
            const SizedBox(height: 8),
            ProgressBar(value: ratio, color: color),
          ],
        ),
      ),
    );
  }
}

class _SourceRow extends StatelessWidget {
  final String label;
  final int count;
  final double ratio;
  final String suffix;
  const _SourceRow({required this.label, required this.count, required this.ratio, this.suffix = ''});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(label, style: const TextStyle(fontSize: 12.5)),
              Text('$count$suffix', style: TextStyle(fontSize: 12, color: AppColors.steel, fontFamily: 'monospace')),
            ],
          ),
          const SizedBox(height: 5),
          ProgressBar(value: ratio),
        ],
      ),
    );
  }
}
