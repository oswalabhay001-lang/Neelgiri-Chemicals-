import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Unified push-notification feed — new lead, order approved, urgent
/// order, low stock, vendor delay, etc. — grouped exactly as described
/// in the spec, filterable by department.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  String _filter = 'All';

  List<AppNotification> get _items {
    if (_filter == 'All') return MockData.notifications;
    return MockData.notifications.where((n) => n.category == _filter.toLowerCase()).toList();
  }

  IconData _iconFor(String category) => switch (category) {
        'sales' => Icons.trending_up_rounded,
        'warehouse' => Icons.warehouse_outlined,
        'purchase' => Icons.shopping_cart_outlined,
        _ => Icons.notifications_outlined,
      };

  Color _colorFor(String category) => switch (category) {
        'sales' => AppColors.blue,
        'warehouse' => AppColors.amber,
        'purchase' => AppColors.green,
        _ => AppColors.steel,
      };

  @override
  Widget build(BuildContext context) {
    final unread = MockData.notifications.where((n) => !n.read).length;
    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications${unread > 0 ? ' ($unread)' : ''}'),
        actions: [
          TextButton(
            onPressed: () => setState(() {
              for (final n in MockData.notifications) {
                n.read = true;
              }
            }),
            child: const Text('Mark all read'),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
              child: FilterChipsRow(
                options: const ['All', 'Sales', 'Warehouse', 'Purchase'],
                selected: _filter,
                onSelected: (v) => setState(() => _filter = v),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _items.isEmpty
                  ? const EmptyState(message: 'Nothing here yet.', icon: Icons.notifications_none)
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      itemCount: _items.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemBuilder: (context, i) {
                        final n = _items[i];
                        return Card(
                          color: n.read ? null : AppColors.blueSoft.withValues(alpha: 0.4),
                          child: ListTile(
                            onTap: () => setState(() => n.read = true),
                            leading: CircleAvatar(
                              backgroundColor: _colorFor(n.category).withValues(alpha: 0.14),
                              child: Icon(_iconFor(n.category), size: 18, color: _colorFor(n.category)),
                            ),
                            title: Text(n.title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 3),
                              child: Text(n.body, style: const TextStyle(fontSize: 12)),
                            ),
                            trailing: Text(n.time, style: TextStyle(fontSize: 10.5, color: AppColors.steel)),
                            isThreeLine: true,
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
