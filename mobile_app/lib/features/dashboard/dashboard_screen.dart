import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// One dashboard screen that renders a different KPI set depending on the
/// signed-in role, exactly as the spec calls for ("different dashboard
/// for every department"). Keeping it one file makes the per-role layout
/// differences easy to compare side by side.
class DashboardScreen extends StatelessWidget {
  final AppRole role;
  const DashboardScreen({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
      children: [
        if (role.isSales) ..._salesDashboard(context),
        if (role.isWarehouse) ..._warehouseDashboard(context),
        if (role.isPurchase) ..._purchaseDashboard(context),
        if (role == AppRole.superAdmin) ..._adminDashboard(context),
      ],
    );
  }

  List<Widget> _salesDashboard(BuildContext context) {
    final isManager = role == AppRole.salesManager;
    final leads = MockData.leads;
    final pendingFollowUps = leads.where((l) => l.nextFollowUp.toLowerCase().contains('today') || l.nextFollowUp.toLowerCase().contains('overdue')).length;
    final visitsToday = MockData.visits.length;
    final doneVisits = MockData.visits.where((v) => v.status == 'done').length;
    final myOrders = MockData.salesOrders;
    final pendingOrders = myOrders.where((o) => !['Delivered', 'Completed', 'Cancelled'].contains(o.status)).length;
    final completedOrders = myOrders.where((o) => o.status == 'Completed' || o.status == 'Delivered').length;

    return [
      StatGrid(tiles: [
        StatTile(label: "Today's Visits", value: '$doneVisits / $visitsToday', icon: Icons.map_outlined, sub: '${visitsToday - doneVisits} remaining'),
        StatTile(label: "Today's Orders", value: '3', icon: Icons.receipt_long_outlined, sub: '₹5.9L value', subColor: AppColors.green),
        StatTile(label: 'Monthly Target', value: '68%', icon: Icons.flag_outlined, sub: '₹18.4L of ₹27L'),
        StatTile(label: 'Pending Orders', value: '$pendingOrders', icon: Icons.hourglass_empty, sub: 'across warehouses'),
        StatTile(label: 'Completed Orders', value: '$completedOrders', icon: Icons.task_alt_outlined, sub: 'this month', subColor: AppColors.green),
        StatTile(label: 'Pending Leads', value: '$pendingFollowUps', icon: Icons.person_search_outlined, sub: 'need follow-up today', subColor: AppColors.amber),
      ]),
      const SectionHeader(title: 'Revenue', hint: 'month to date'),
      Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('₹18.4L', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700)),
                  StatusPill(label: '↑ 12% vs last month', color: AppColors.green),
                ],
              ),
              const SizedBox(height: 12),
              const ProgressBar(value: 0.68),
              const SizedBox(height: 6),
              Text('68% of ₹27L target', style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
            ],
          ),
        ),
      ),
      if (isManager) ...[
        const SectionHeader(title: 'Team — Today', hint: '3 executives'),
        Card(
          child: Column(
            children: [
              _teamRow('Rohit Deshmukh', 'Mumbai Territory', '2 visits · 1 order'),
              const Divider(height: 1),
              _teamRow('Priya Iyer', 'Pune Territory', '1 visit · 2 orders'),
            ],
          ),
        ),
      ],
      const SectionHeader(title: 'Follow-ups due', hint: '${pendingFollowUps} leads'),
      ...leads.where((l) => l.nextFollowUp.toLowerCase().contains('today') || l.nextFollowUp.toLowerCase().contains('overdue')).map(
            (l) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(l.company, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                subtitle: Text('${l.product} · ${l.nextFollowUp}', style: const TextStyle(fontSize: 12)),
                trailing: StatusPill(label: l.stage),
              ),
            ),
          ),
    ];
  }

  Widget _teamRow(String name, String scope, String activity) {
    return ListTile(
      leading: AvatarBadge(initials: name.split(' ').map((p) => p[0]).take(2).join()),
      title: Text(name, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      subtitle: Text('$scope · $activity', style: const TextStyle(fontSize: 11.5)),
    );
  }

  List<Widget> _warehouseDashboard(BuildContext context) {
    final orders = MockData.salesOrders;
    final pending = orders.where((o) => o.status == 'Pending' || o.status == 'Approved').length;
    final processing = orders.where((o) => ['Warehouse Assigned', 'Processing', 'Packing'].contains(o.status)).length;
    final ready = orders.where((o) => o.status == 'Ready').length;
    final dispatched = orders.where((o) => o.status == 'Dispatch' || o.status == 'Delivered').length;
    final low = MockData.lowStockItems;

    return [
      StatGrid(tiles: [
        StatTile(label: 'Orders Pending', value: '$pending', icon: Icons.inbox_outlined),
        StatTile(label: 'Orders Processing', value: '$processing', icon: Icons.sync, subColor: AppColors.amber),
        StatTile(label: 'Orders Ready', value: '$ready', icon: Icons.inventory_2_outlined, subColor: AppColors.green),
        StatTile(label: 'Orders Dispatched', value: '$dispatched', icon: Icons.local_shipping_outlined),
        StatTile(label: 'Current Stock', value: '${MockData.inventory.length} SKUs', icon: Icons.warehouse_outlined),
        StatTile(label: 'Low Stock Alerts', value: '${low.length}', icon: Icons.warning_amber_rounded, sub: 'below reorder level', subColor: AppColors.red),
      ]),
      const SectionHeader(title: 'Urgent orders', hint: 'needs attention'),
      ...orders.where((o) => o.priority == 'Urgent').map(
            (o) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const Icon(Icons.priority_high, color: AppColors.red),
                title: Text('${o.id} · ${o.clientName}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                subtitle: Text('${o.product} — ${o.quantity}', style: const TextStyle(fontSize: 12)),
                trailing: StatusPill(label: o.status),
              ),
            ),
          ),
      const SectionHeader(title: 'Low stock', hint: '${low.length} items'),
      if (low.isEmpty) const EmptyState(message: 'Nothing below reorder point.'),
      ...low.map(
        (i) => Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            title: Text('${i.material} ${i.grade}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            subtitle: Text('${i.warehouse} · ${i.currentQty.toInt()} / ${i.minStock.toInt()} ${i.unit}', style: const TextStyle(fontSize: 12)),
            trailing: const StatusPill(label: 'Reorder Now', color: AppColors.red),
          ),
        ),
      ),
    ];
  }

  List<Widget> _purchaseDashboard(BuildContext context) {
    final pos = MockData.purchaseOrders;
    final pending = pos.where((p) => p.status == 'Requested' || p.status == 'Quotation').length;
    final vendorPending = pos.where((p) => p.status == 'Ordered').length;
    final transit = pos.where((p) => p.status == 'Transit').length;
    final need = MockData.needToPurchase;

    return [
      StatGrid(tiles: [
        StatTile(label: 'Purchase Orders', value: '${pos.length}', icon: Icons.description_outlined),
        StatTile(label: 'Pending Purchase', value: '$pending', icon: Icons.hourglass_empty, subColor: AppColors.amber),
        StatTile(label: 'Vendor Pending', value: '$vendorPending', icon: Icons.storefront_outlined),
        StatTile(label: 'Goods In Transit', value: '$transit', icon: Icons.local_shipping_outlined, subColor: AppColors.blue),
        StatTile(label: 'Need To Purchase', value: '${need.length}', icon: Icons.add_shopping_cart_outlined, sub: 'auto-suggested', subColor: AppColors.red),
        const StatTile(label: 'Monthly Spend', value: '₹41.2L', icon: Icons.payments_outlined),
      ]),
      const SectionHeader(title: 'Need to purchase', hint: 'auto-suggested from stock levels'),
      ...need.map(
        (n) => Card(
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            title: Text('${n.material} ${n.grade}', style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
            subtitle: Text('${n.quantity.toInt()} ${n.unit} · ${n.reason}', style: const TextStyle(fontSize: 12)),
            trailing: PriorityPill(priority: n.priority),
          ),
        ),
      ),
      const SectionHeader(title: 'Vendor delays', hint: ''),
      Card(
        child: ListTile(
          leading: const Icon(Icons.schedule, color: AppColors.amber),
          title: const Text('Global Pigment Traders', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          subtitle: const Text('PO-7702 delayed by 3 days', style: TextStyle(fontSize: 12)),
        ),
      ),
    ];
  }

  List<Widget> _adminDashboard(BuildContext context) {
    final users = MockData.users;
    final activeUsers = users.where((u) => u.active).length;
    return [
      StatGrid(tiles: [
        StatTile(label: 'Active Users', value: '$activeUsers', icon: Icons.group_outlined),
        StatTile(label: 'Open Leads', value: '${MockData.leads.where((l) => l.stage != 'Won' && l.stage != 'Lost').length}', icon: Icons.outbox_outlined),
        StatTile(label: 'Orders in Flow', value: '${MockData.salesOrders.length}', icon: Icons.receipt_long_outlined),
        StatTile(label: 'Low Stock Items', value: '${MockData.lowStockItems.length}', icon: Icons.warning_amber_rounded, subColor: AppColors.red),
        StatTile(label: 'Open POs', value: '${MockData.purchaseOrders.length}', icon: Icons.description_outlined),
        const StatTile(label: 'Revenue (MTD)', value: '₹18.4L', icon: Icons.trending_up_rounded, subColor: AppColors.green),
      ]),
      const SectionHeader(title: 'Departments at a glance'),
      Card(
        child: Column(
          children: [
            _deptRow('Sales', '2 managers · 6 executives', Icons.trending_up_rounded),
            const Divider(height: 1),
            _deptRow('Warehouse', '3 warehouses · 11 staff', Icons.warehouse_outlined),
            const Divider(height: 1),
            _deptRow('Purchase', '3 vendors · 5 open POs', Icons.shopping_cart_outlined),
          ],
        ),
      ),
    ];
  }

  Widget _deptRow(String name, String detail, IconData icon) {
    return ListTile(
      leading: Icon(icon, color: AppColors.petrol),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
      subtitle: Text(detail, style: const TextStyle(fontSize: 12)),
    );
  }
}
