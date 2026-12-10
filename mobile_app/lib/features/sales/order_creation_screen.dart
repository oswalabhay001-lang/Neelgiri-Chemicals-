import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Full order-creation form matching the field list in the spec:
/// client/company/GST, contact, product/material/grade/color, quantity,
/// delivery, priority, transport, payment terms, remarks, attachments,
/// and warehouse assignment (manual or automatic — lowest pending load).
class OrderCreationScreen extends StatefulWidget {
  const OrderCreationScreen({super.key});

  @override
  State<OrderCreationScreen> createState() => _OrderCreationScreenState();
}

class _OrderCreationScreenState extends State<OrderCreationScreen> {
  String _priority = 'Normal';
  String _assignment = 'Automatic';
  String? _manualWarehouse;

  // Simulated pending-order counts per warehouse, used to preview the
  // "assign to the least-loaded warehouse" algorithm from the spec.
  static const _pendingLoad = {
    'Mumbai WH-1 (Bhiwandi)': 5,
    'Vapi WH-2': 2,
    'Chennai WH-3': 8,
  };

  String get _autoWarehouse =>
      _pendingLoad.entries.reduce((a, b) => a.value <= b.value ? a : b).key;

  void _submit() {
    final assigned = _assignment == 'Automatic' ? _autoWarehouse : (_manualWarehouse ?? MockData.warehouses.first);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Order created and assigned to $assigned.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Order')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
        children: [
          const _FormSection(title: 'Client'),
          const TextField(decoration: InputDecoration(labelText: 'Client name')),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'Company')),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'GST number')),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(child: TextField(decoration: InputDecoration(labelText: 'Contact person'))),
              SizedBox(width: 10),
              Expanded(child: TextField(decoration: InputDecoration(labelText: 'Phone'), keyboardType: TextInputType.phone)),
            ],
          ),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'Email')),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'Address'), maxLines: 2),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(child: TextField(decoration: InputDecoration(labelText: 'State'))),
              SizedBox(width: 10),
              Expanded(child: TextField(decoration: InputDecoration(labelText: 'Country'))),
            ],
          ),
          const _FormSection(title: 'Product'),
          const TextField(decoration: InputDecoration(labelText: 'Product / Material')),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(child: TextField(decoration: InputDecoration(labelText: 'Grade'))),
              SizedBox(width: 10),
              Expanded(child: TextField(decoration: InputDecoration(labelText: 'Color'))),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: const [
              Expanded(child: TextField(decoration: InputDecoration(labelText: 'Quantity'), keyboardType: TextInputType.number)),
              SizedBox(width: 10),
              Expanded(child: TextField(decoration: InputDecoration(labelText: 'Unit (kg / MT)'))),
            ],
          ),
          const _FormSection(title: 'Delivery & terms'),
          const TextField(decoration: InputDecoration(labelText: 'Expected delivery date', suffixIcon: Icon(Icons.calendar_today_outlined, size: 18))),
          const SizedBox(height: 12),
          Text('Priority', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.steel)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            children: ['Low', 'Normal', 'High', 'Urgent'].map((p) {
              final selected = p == _priority;
              return ChoiceChip(
                label: Text(p),
                selected: selected,
                onSelected: (_) => setState(() => _priority = p),
                selectedColor: AppColors.petrol,
                labelStyle: TextStyle(color: selected ? Colors.white : null, fontSize: 12),
                shape: const StadiumBorder(),
              );
            }).toList(),
          ),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'Transportation')),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'Payment terms')),
          const SizedBox(height: 12),
          const TextField(decoration: InputDecoration(labelText: 'Remarks'), maxLines: 2),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(child: UploadTile(label: 'Add photo', icon: Icons.photo_outlined)),
              const SizedBox(width: 10),
              Expanded(child: UploadTile(label: 'Add document', icon: Icons.description_outlined)),
            ],
          ),
          const _FormSection(title: 'Warehouse assignment'),
          Row(
            children: [
              Expanded(
                child: RadioListTile<String>(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  value: 'Automatic',
                  groupValue: _assignment,
                  onChanged: (v) => setState(() => _assignment = v!),
                  title: const Text('Automatic', style: TextStyle(fontSize: 13)),
                ),
              ),
              Expanded(
                child: RadioListTile<String>(
                  contentPadding: EdgeInsets.zero,
                  dense: true,
                  value: 'Manual',
                  groupValue: _assignment,
                  onChanged: (v) => setState(() => _assignment = v!),
                  title: const Text('Manual', style: TextStyle(fontSize: 13)),
                ),
              ),
            ],
          ),
          if (_assignment == 'Automatic')
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: AppColors.blueSoft, borderRadius: BorderRadius.circular(10)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Assigns to the warehouse with the lowest pending order count:', style: TextStyle(fontSize: 11.5, color: AppColors.blue)),
                  const SizedBox(height: 6),
                  ..._pendingLoad.entries.map((e) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          children: [
                            Expanded(child: Text(e.key, style: const TextStyle(fontSize: 12))),
                            Text('${e.value} orders', style: const TextStyle(fontSize: 12, fontFamily: 'monospace')),
                          ],
                        ),
                      )),
                  const SizedBox(height: 6),
                  Text('→ Will assign to $_autoWarehouse', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.blue)),
                ],
              ),
            )
          else
            DropdownButtonFormField<String>(
              initialValue: _manualWarehouse,
              decoration: const InputDecoration(labelText: 'Select warehouse'),
              items: MockData.warehouses.map((w) => DropdownMenuItem(value: w, child: Text(w))).toList(),
              onChanged: (v) => setState(() => _manualWarehouse = v),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton(onPressed: _submit, child: const Text('Submit Order')),
        ),
      ),
    );
  }
}

class _FormSection extends StatelessWidget {
  final String title;
  const _FormSection({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 10),
      child: Text(title, style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w700)),
    );
  }
}
