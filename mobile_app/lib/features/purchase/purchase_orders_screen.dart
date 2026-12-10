import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Purchase order list with the Requested → ... → Completed status flow,
/// plus a "New PO" sheet covering the vendor/material/price/GST fields
/// from the spec.
class PurchaseOrdersScreen extends StatefulWidget {
  const PurchaseOrdersScreen({super.key});

  @override
  State<PurchaseOrdersScreen> createState() => _PurchaseOrdersScreenState();
}

class _PurchaseOrdersScreenState extends State<PurchaseOrdersScreen> {
  String _filter = 'All';

  List<PurchaseOrder> get _orders {
    final all = MockData.purchaseOrders;
    if (_filter == 'All') return all;
    if (_filter == 'Open') return all.where((p) => !['Completed', 'Cancelled', 'Received'].contains(p.status)).toList();
    return all.where((p) => p.status == 'Received' || p.status == 'Completed').toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            children: [
              FilterChipsRow(options: const ['All', 'Open', 'Received'], selected: _filter, onSelected: (v) => setState(() => _filter = v)),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  itemCount: _orders.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, i) => _PoCard(po: _orders[i]),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showNewPoSheet(context),
        icon: const Icon(Icons.add),
        label: const Text('New PO'),
      ),
    );
  }

  void _showNewPoSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _NewPoSheet(),
    );
  }
}

class _PoCard extends StatefulWidget {
  final PurchaseOrder po;
  const _PoCard({required this.po});

  @override
  State<_PoCard> createState() => _PoCardState();
}

class _PoCardState extends State<_PoCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final po = widget.po;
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
                      Text(po.vendor, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                      const SizedBox(height: 2),
                      Text(po.id, style: TextStyle(fontSize: 11, color: AppColors.steel, fontFamily: 'monospace')),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => setState(() => _expanded = !_expanded),
                  icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more, size: 20),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text('${po.material} (${po.grade}) · ${po.quantity} @ ${po.price}', style: const TextStyle(fontSize: 12.5)),
            const SizedBox(height: 10),
            Row(
              children: [
                StatusDropdown(value: po.status, options: kPurchaseStatuses, onChanged: (v) => setState(() => po.status = v)),
                const Spacer(),
                Text('ETA ${po.expectedDelivery}', style: TextStyle(fontSize: 11, color: AppColors.steel)),
              ],
            ),
            if (_expanded) ...[
              const Divider(height: 20),
              Text('GST: ${po.gst}', style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(child: UploadTile(label: 'Invoice', icon: Icons.receipt_outlined)),
                  const SizedBox(width: 8),
                  Expanded(child: UploadTile(label: 'Challan', icon: Icons.description_outlined)),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _NewPoSheet extends StatelessWidget {
  const _NewPoSheet();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(18))),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(child: Container(width: 36, height: 4, decoration: BoxDecoration(color: AppColors.lineLight, borderRadius: BorderRadius.circular(4)))),
              const SizedBox(height: 16),
              const Text('New Purchase Order', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                decoration: const InputDecoration(labelText: 'Vendor'),
                items: MockData.vendors.map((v) => DropdownMenuItem(value: v.name, child: Text(v.name))).toList(),
                onChanged: (_) {},
              ),
              const SizedBox(height: 12),
              Row(
                children: const [
                  Expanded(child: TextField(decoration: InputDecoration(labelText: 'Material'))),
                  SizedBox(width: 10),
                  Expanded(child: TextField(decoration: InputDecoration(labelText: 'Grade'))),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: const [
                  Expanded(child: TextField(decoration: InputDecoration(labelText: 'Quantity'))),
                  SizedBox(width: 10),
                  Expanded(child: TextField(decoration: InputDecoration(labelText: 'Price / unit'))),
                ],
              ),
              const SizedBox(height: 12),
              const TextField(decoration: InputDecoration(labelText: 'Expected delivery date', suffixIcon: Icon(Icons.calendar_today_outlined, size: 18))),
              const SizedBox(height: 12),
              const TextField(decoration: InputDecoration(labelText: 'Remarks'), maxLines: 2),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Purchase order raised for approval.')));
                },
                child: const Text('Create PO'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
