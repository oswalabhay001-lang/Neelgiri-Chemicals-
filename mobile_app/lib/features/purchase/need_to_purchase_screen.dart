import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Auto-generated purchase suggestions — triggered, per the spec, when
/// stock drops below minimum or an order reserves more than what's
/// available.
class NeedToPurchaseScreen extends StatelessWidget {
  const NeedToPurchaseScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final needs = MockData.needToPurchase;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.amberSoft, borderRadius: BorderRadius.circular(10)),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, size: 16, color: AppColors.amber),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Auto-suggested from live stock levels and unfulfilled reservations.',
                    style: const TextStyle(fontSize: 11.5, color: Color(0xFF8A5116), fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const SectionHeader(title: 'Suggested purchases', hint: '${needs.length} items'),
          ...needs.map((n) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text('${n.material} ${n.grade}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                          ),
                          PriorityPill(priority: n.priority),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text('${n.quantity.toInt()} ${n.unit} needed', style: const TextStyle(fontSize: 12.5, fontFamily: 'monospace', fontWeight: FontWeight.w600)),
                      const SizedBox(height: 4),
                      Text(n.reason, style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: OutlinedButton(
                          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Draft PO created for ${n.material} ${n.grade}.')),
                          ),
                          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8)),
                          child: const Text('Raise PO', style: TextStyle(fontSize: 12)),
                        ),
                      ),
                    ],
                  ),
                ),
              )),
        ],
      ),
    );
  }
}
