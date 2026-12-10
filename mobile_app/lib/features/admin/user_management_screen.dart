import 'package:flutter/material.dart';
import '../../core/data/mock_data.dart';
import '../../core/models/models.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Admin Panel → Users: create/deactivate users, assign roles &
/// departments — the Super Admin capabilities from the spec.
class UserManagementScreen extends StatefulWidget {
  const UserManagementScreen({super.key});

  @override
  State<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends State<UserManagementScreen> {
  String _filter = 'All';

  List<AppUser> get _users {
    if (_filter == 'All') return MockData.users;
    if (_filter == 'Active') return MockData.users.where((u) => u.active).toList();
    return MockData.users.where((u) => !u.active).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Column(
            children: [
              FilterChipsRow(options: const ['All', 'Active', 'Deactivated'], selected: _filter, onSelected: (v) => setState(() => _filter = v)),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.separated(
                  itemCount: _users.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, i) => _UserCard(user: _users[i]),
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreateUserSheet(context),
        icon: const Icon(Icons.person_add_alt_1_outlined),
        label: const Text('Create User'),
      ),
    );
  }

  void _showCreateUserSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => const _CreateUserSheet(),
    );
  }
}

class _UserCard extends StatelessWidget {
  final AppUser user;
  const _UserCard({required this.user});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            AvatarBadge(initials: user.initials),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text(user.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5))),
                      StatusPill(label: user.active ? 'Active' : 'Deactivated'),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text('${user.role.label} · ${user.scope}', style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
                  const SizedBox(height: 2),
                  Text(user.employeeId, style: TextStyle(fontSize: 10.5, color: AppColors.steel, fontFamily: 'monospace')),
                ],
              ),
            ),
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert, size: 18),
              onSelected: (v) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$v — ${user.name}'))),
              itemBuilder: (context) => const [
                PopupMenuItem(value: 'Assign role', child: Text('Assign role')),
                PopupMenuItem(value: 'Reset password', child: Text('Reset password')),
                PopupMenuItem(value: 'Deactivate', child: Text('Deactivate')),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CreateUserSheet extends StatefulWidget {
  const _CreateUserSheet();

  @override
  State<_CreateUserSheet> createState() => _CreateUserSheetState();
}

class _CreateUserSheetState extends State<_CreateUserSheet> {
  AppRole _role = AppRole.salesExecutive;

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
              const Text('Create User', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(height: 16),
              const TextField(decoration: InputDecoration(labelText: 'Full name')),
              const SizedBox(height: 12),
              const TextField(decoration: InputDecoration(labelText: 'Employee ID')),
              const SizedBox(height: 12),
              const TextField(decoration: InputDecoration(labelText: 'Mobile number'), keyboardType: TextInputType.phone),
              const SizedBox(height: 12),
              const TextField(decoration: InputDecoration(labelText: 'Email')),
              const SizedBox(height: 12),
              DropdownButtonFormField<AppRole>(
                initialValue: _role,
                decoration: const InputDecoration(labelText: 'Role'),
                items: AppRole.values.map((r) => DropdownMenuItem(value: r, child: Text(r.label))).toList(),
                onChanged: (v) => setState(() => _role = v ?? _role),
              ),
              const SizedBox(height: 12),
              const TextField(decoration: InputDecoration(labelText: 'Department / Scope')),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('User created. Credentials sent via SMS.')));
                },
                child: const Text('Create User'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
