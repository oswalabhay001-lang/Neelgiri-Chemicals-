import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';
import 'order_creation_screen.dart';

/// "My Orders" — orders this salesperson has raised, with the status
/// each is currently at in the Pending → ... → Completed flow.
class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  String _filter = 'All';

  List<SalesOrder> get _orders {
    final all = MockData.salesOrders;
    switch (_filter) {
      case 'Pending':
        return all.where((o) => !['Delivered', 'Completed', 'Cancelled'].contains(o.status)).toList();
      case 'Completed':
        return all.where((o) => o.status == 'Delivered' || o.status == 'Completed').toList();
      default:
        return all;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            children: [
              FilterChipsRow(options: const ['All', 'Pending', 'Completed'], selected: _filter, onSelected: (v) => setState(() => _filter = v)),
              const SizedBox(height: 12),
              Expanded(
                child: _orders.isEmpty
                    ? const EmptyState(message: 'No orders in this filter.', icon: Icons.receipt_long_outlined)
                    : ListView.separated(
                        itemCount: _orders.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, i) => _OrderCard(order: _orders[i]),
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const OrderCreationScreen())),
        icon: const Icon(Icons.add),
        label: const Text('New Order'),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final SalesOrder order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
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
                      Text(order.company, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
                      const SizedBox(height: 2),
                      Text(order.id, style: TextStyle(fontSize: 11, color: AppColors.steel, fontFamily: 'monospace')),
                    ],
                  ),
                ),
                PriorityPill(priority: order.priority),
              ],
            ),
            const SizedBox(height: 10),
            Text('${order.product} (${order.grade}) · ${order.quantity}', style: const TextStyle(fontSize: 12.5)),
            const SizedBox(height: 4),
            Text('Warehouse: ${order.warehouse}', style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
            const SizedBox(height: 10),
            Row(
              children: [
                StatusPill(label: order.status),
                const Spacer(),
                Text('ETA ${order.expectedDelivery}', style: TextStyle(fontSize: 11, color: AppColors.steel)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
