import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/state/session.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';
import '../admin/user_management_screen.dart';
import '../crm/leads_screen.dart';
import '../dashboard/dashboard_screen.dart';
import '../notifications/notifications_screen.dart';
import '../purchase/need_to_purchase_screen.dart';
import '../purchase/purchase_orders_screen.dart';
import '../purchase/vendors_screen.dart';
import '../reports/reports_screen.dart';
import '../sales/orders_screen.dart';
import '../sales/visits_screen.dart';
import '../settings/settings_screen.dart';
import '../warehouse/inventory_screen.dart';
import '../warehouse/warehouse_orders_screen.dart';

class _NavEntry {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  final Widget Function(AppRole role) builder;
  const _NavEntry({required this.label, required this.icon, required this.activeIcon, required this.builder});
}

/// Bottom navigation items differ by role, matching each department's
/// own dashboard + modules. Items not on the bottom bar (Reports,
/// Settings, Notifications, Admin) are always reachable from the drawer.
List<_NavEntry> _navForRole(AppRole role) {
  final dashboard = _NavEntry(
    label: 'Dashboard',
    icon: Icons.space_dashboard_outlined,
    activeIcon: Icons.space_dashboard,
    builder: (role) => DashboardScreen(role: role),
  );

  switch (role) {
    case AppRole.superAdmin:
      return [
        dashboard,
        _NavEntry(label: 'CRM', icon: Icons.person_search_outlined, activeIcon: Icons.person_search, builder: (_) => const LeadsScreen()),
        _NavEntry(label: 'Warehouse', icon: Icons.warehouse_outlined, activeIcon: Icons.warehouse, builder: (_) => const WarehouseOrdersScreen()),
        _NavEntry(label: 'Purchase', icon: Icons.shopping_cart_outlined, activeIcon: Icons.shopping_cart, builder: (_) => const PurchaseOrdersScreen()),
        _NavEntry(label: 'Admin', icon: Icons.admin_panel_settings_outlined, activeIcon: Icons.admin_panel_settings, builder: (_) => const UserManagementScreen()),
      ];
    case AppRole.salesManager:
      return [
        dashboard,
        _NavEntry(label: 'Leads', icon: Icons.person_search_outlined, activeIcon: Icons.person_search, builder: (_) => const LeadsScreen()),
        _NavEntry(label: 'Orders', icon: Icons.receipt_long_outlined, activeIcon: Icons.receipt_long, builder: (_) => const OrdersScreen()),
        _NavEntry(label: 'Reports', icon: Icons.bar_chart_outlined, activeIcon: Icons.bar_chart, builder: (_) => const ReportsScreen()),
      ];
    case AppRole.salesExecutive:
      return [
        dashboard,
        _NavEntry(label: 'Leads', icon: Icons.person_search_outlined, activeIcon: Icons.person_search, builder: (_) => const LeadsScreen()),
        _NavEntry(label: 'Visits', icon: Icons.map_outlined, activeIcon: Icons.map, builder: (_) => const VisitsScreen()),
        _NavEntry(label: 'Orders', icon: Icons.receipt_long_outlined, activeIcon: Icons.receipt_long, builder: (_) => const OrdersScreen()),
      ];
    case AppRole.warehouseManager:
      return [
        dashboard,
        _NavEntry(label: 'Orders', icon: Icons.inbox_outlined, activeIcon: Icons.inbox, builder: (_) => const WarehouseOrdersScreen()),
        _NavEntry(label: 'Stock', icon: Icons.warehouse_outlined, activeIcon: Icons.warehouse, builder: (_) => const InventoryScreen()),
        _NavEntry(label: 'Reports', icon: Icons.bar_chart_outlined, activeIcon: Icons.bar_chart, builder: (_) => const ReportsScreen()),
      ];
    case AppRole.warehouseStaff:
      return [
        dashboard,
        _NavEntry(label: 'Orders', icon: Icons.inbox_outlined, activeIcon: Icons.inbox, builder: (_) => const WarehouseOrdersScreen()),
        _NavEntry(label: 'Stock', icon: Icons.warehouse_outlined, activeIcon: Icons.warehouse, builder: (_) => const InventoryScreen()),
      ];
    case AppRole.purchaseManager:
      return [
        dashboard,
        _NavEntry(label: 'POs', icon: Icons.description_outlined, activeIcon: Icons.description, builder: (_) => const PurchaseOrdersScreen()),
        _NavEntry(label: 'Vendors', icon: Icons.storefront_outlined, activeIcon: Icons.storefront, builder: (_) => const VendorsScreen()),
        _NavEntry(label: 'Need', icon: Icons.add_shopping_cart_outlined, activeIcon: Icons.add_shopping_cart, builder: (_) => const NeedToPurchaseScreen()),
      ];
    case AppRole.purchaseExecutive:
      return [
        dashboard,
        _NavEntry(label: 'POs', icon: Icons.description_outlined, activeIcon: Icons.description, builder: (_) => const PurchaseOrdersScreen()),
        _NavEntry(label: 'Vendors', icon: Icons.storefront_outlined, activeIcon: Icons.storefront, builder: (_) => const VendorsScreen()),
      ];
  }
}

const _titleForRole = {
  AppRole.superAdmin: 'CEO Overview',
  AppRole.salesManager: 'Sales Overview',
  AppRole.salesExecutive: 'My Day',
  AppRole.warehouseManager: 'Warehouse Overview',
  AppRole.warehouseStaff: 'Warehouse',
  AppRole.purchaseManager: 'Purchase Overview',
  AppRole.purchaseExecutive: 'Purchase',
};

/// App shell shown after login: role-aware bottom navigation + a drawer
/// for cross-cutting items (Notifications, Reports/Admin overflow,
/// Settings, Switch role for the demo, Logout).
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    final role = session.role;
    final nav = _navForRole(role);
    final index = _index.clamp(0, nav.length - 1);
    final titles = [..._navForRole(role).map((e) => e.label)];
    titles[0] = _titleForRole[role] ?? 'Dashboard';

    return Scaffold(
      appBar: AppBar(
        title: Text(titles[index]),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NotificationsScreen())),
          ),
        ],
      ),
      drawer: _AppDrawer(role: role),
      body: nav[index].builder(role),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) => setState(() => _index = i),
        items: nav
            .map((e) => BottomNavigationBarItem(icon: Icon(e.icon), activeIcon: Icon(e.activeIcon), label: e.label))
            .toList(),
      ),
    );
  }
}

class _AppDrawer extends StatelessWidget {
  final AppRole role;
  const _AppDrawer({required this.role});

  @override
  Widget build(BuildContext context) {
    final session = context.read<SessionController>();
    final user = session.user;
    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Row(
                children: [
                  AvatarBadge(initials: user.initials, size: 44),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(user.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                        Text(user.role.label, style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Expanded(
              child: ListView(
                children: [
                  if (role != AppRole.superAdmin)
                    ListTile(
                      leading: const Icon(Icons.bar_chart_outlined),
                      title: const Text('Reports & Analytics', style: TextStyle(fontSize: 13.5)),
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReportsScreen()));
                      },
                    ),
                  if (role.isPurchase && role != AppRole.purchaseManager)
                    ListTile(
                      leading: const Icon(Icons.add_shopping_cart_outlined),
                      title: const Text('Need to Purchase', style: TextStyle(fontSize: 13.5)),
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NeedToPurchaseScreen()));
                      },
                    ),
                  if (role == AppRole.superAdmin)
                    ListTile(
                      leading: const Icon(Icons.bar_chart_outlined),
                      title: const Text('Reports & Analytics', style: TextStyle(fontSize: 13.5)),
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.of(context).push(MaterialPageRoute(builder: (_) => const ReportsScreen()));
                      },
                    ),
                  ListTile(
                    leading: const Icon(Icons.notifications_outlined),
                    title: const Text('Notifications', style: TextStyle(fontSize: 13.5)),
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NotificationsScreen()));
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.settings_outlined),
                    title: const Text('Settings', style: TextStyle(fontSize: 13.5)),
                    onTap: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SettingsScreen()));
                    },
                  ),
                  const Divider(),
                  const Padding(
                    padding: EdgeInsets.fromLTRB(16, 4, 16, 6),
                    child: Text('SWITCH ROLE (DEMO)', style: TextStyle(fontSize: 10.5, letterSpacing: .4, color: AppColors.steel, fontWeight: FontWeight.w700)),
                  ),
                  ...AppRole.values.map(
                    (r) => RadioListTile<AppRole>(
                      dense: true,
                      value: r,
                      groupValue: role,
                      title: Text(r.label, style: const TextStyle(fontSize: 13)),
                      onChanged: (v) {
                        Navigator.of(context).pop();
                        if (v != null) session.loginAs(_userFor(v));
                      },
                    ),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.logout, color: AppColors.red),
              title: const Text('Sign Out', style: TextStyle(fontSize: 13.5, color: AppColors.red)),
              onTap: () {
                Navigator.of(context).pop();
                session.logout();
              },
            ),
          ],
        ),
      ),
    );
  }
}

AppUser _userFor(AppRole role) {
  // Picks a mock user that already has the requested role, falling back
  // to the primary demo user, purely so the drawer's "switch role"
  // control has something concrete to log in as.
  AppUser match = MockData.users.firstWhere(
    (u) => u.role == role,
    orElse: () => MockData.currentUser,
  );
  return match;
}
