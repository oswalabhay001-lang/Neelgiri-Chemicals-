import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Warehouse order queue with the filters, status dropdown, remarks and
/// dispatch-document uploads the spec calls for (Pending → ... →
/// Completed / Rejected / Cancelled / Hold).
class WarehouseOrdersScreen extends StatefulWidget {
  const WarehouseOrdersScreen({super.key});

  @override
  State<WarehouseOrdersScreen> createState() => _WarehouseOrdersScreenState();
}

class _WarehouseOrdersScreenState extends State<WarehouseOrdersScreen> {
  String _warehouse = 'All';
  String _filter = 'All';

  List<SalesOrder> get _orders {
    var list = MockData.salesOrders;
    if (_warehouse != 'All') list = list.where((o) => o.warehouse == _warehouse).toList();
    switch (_filter) {
      case 'Pending':
        list = list.where((o) => o.status == 'Pending' || o.status == 'Approved').toList();
      case 'Priority':
        list = list.where((o) => o.priority == 'Urgent' || o.priority == 'High').toList();
      case 'Completed':
        list = list.where((o) => o.status == 'Completed' || o.status == 'Delivered').toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
        child: Column(
          children: [
            FilterChipsRow(
              options: ['All', ...MockData.warehouses],
              selected: _warehouse,
              onSelected: (v) => setState(() => _warehouse = v),
            ),
            const SizedBox(height: 8),
            FilterChipsRow(
              options: const ['All', 'Pending', 'Priority', 'Completed'],
              selected: _filter,
              onSelected: (v) => setState(() => _filter = v),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: _orders.isEmpty
                  ? const EmptyState(message: 'No orders match this filter.', icon: Icons.inbox_outlined)
                  : ListView.separated(
                      itemCount: _orders.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, i) => _WarehouseOrderCard(order: _orders[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WarehouseOrderCard extends StatefulWidget {
  final SalesOrder order;
  const _WarehouseOrderCard({required this.order});

  @override
  State<_WarehouseOrderCard> createState() => _WarehouseOrderCardState();
}

class _WarehouseOrderCardState extends State<_WarehouseOrderCard> {
  bool _expanded = false;
  final _remarksController = TextEditingController();

  @override
  void dispose() {
    _remarksController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.order;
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
                      Text(o.clientName, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                      const SizedBox(height: 2),
                      Text('${o.id} · ${o.salesPerson}', style: TextStyle(fontSize: 11, color: AppColors.steel)),
                    ],
                  ),
                ),
                PriorityPill(priority: o.priority),
              ],
            ),
            const SizedBox(height: 10),
            Text('${o.product} (${o.grade}) · ${o.quantity}', style: const TextStyle(fontSize: 12.5)),
            const SizedBox(height: 10),
            Row(
              children: [
                StatusDropdown(
                  value: o.status,
                  options: kOrderStatuses,
                  onChanged: (v) => setState(() => o.status = v),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () => setState(() => _expanded = !_expanded),
                  icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more, size: 20),
                  visualDensity: VisualDensity.compact,
                ),
              ],
            ),
            if (_expanded) ...[
              const Divider(height: 20),
              TextField(
                controller: _remarksController,
                decoration: const InputDecoration(labelText: 'Remarks (e.g. Material short, Truck delayed)'),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: UploadTile(label: 'Packing images', icon: Icons.photo_outlined)),
                  const SizedBox(width: 8),
                  Expanded(child: UploadTile(label: 'Invoice', icon: Icons.receipt_outlined)),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: UploadTile(label: 'LR copy', icon: Icons.local_shipping_outlined)),
                  const SizedBox(width: 8),
                  Expanded(child: UploadTile(label: 'Dispatch slip', icon: Icons.description_outlined)),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
