import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/models/models.dart';
import '../../core/state/session.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/widgets.dart';

/// Settings — dark mode, language, notification toggles, role
/// permissions summary, backup, and sign out, as listed in the spec.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _pushSales = true;
  bool _pushWarehouse = true;
  bool _pushPurchase = true;

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    final user = session.user;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Card(
            child: ListTile(
              leading: AvatarBadge(initials: user.initials, size: 44),
              title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              subtitle: Text('${user.role.label} · ${user.scope}', style: const TextStyle(fontSize: 12)),
            ),
          ),
          const SectionHeader(title: 'Appearance'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Dark mode', style: TextStyle(fontSize: 13)),
                  value: session.themeMode == ThemeMode.dark,
                  onChanged: (v) => session.setThemeMode(v ? ThemeMode.dark : ThemeMode.light),
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Language', style: TextStyle(fontSize: 13)),
                  trailing: DropdownButton<String>(
                    value: session.language,
                    underline: const SizedBox(),
                    items: ['English', 'Hindi'].map((l) => DropdownMenuItem(value: l, child: Text(l))).toList(),
                    onChanged: (v) {
                      if (v != null) session.setLanguage(v);
                    },
                  ),
                ),
              ],
            ),
          ),
          const SectionHeader(title: 'Notifications'),
          Card(
            child: Column(
              children: [
                SwitchListTile(title: const Text('Sales alerts', style: TextStyle(fontSize: 13)), value: _pushSales, onChanged: (v) => setState(() => _pushSales = v)),
                const Divider(height: 1),
                SwitchListTile(title: const Text('Warehouse alerts', style: TextStyle(fontSize: 13)), value: _pushWarehouse, onChanged: (v) => setState(() => _pushWarehouse = v)),
                const Divider(height: 1),
                SwitchListTile(title: const Text('Purchase alerts', style: TextStyle(fontSize: 13)), value: _pushPurchase, onChanged: (v) => setState(() => _pushPurchase = v)),
              ],
            ),
          ),
          const SectionHeader(title: 'Security'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Remember this device', style: TextStyle(fontSize: 13)),
                  value: session.rememberDevice,
                  onChanged: session.setRememberDevice,
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Role permissions', style: TextStyle(fontSize: 13)),
                  subtitle: Text('Viewing as ${user.role.label}', style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
                  trailing: const Icon(Icons.chevron_right, size: 18),
                  onTap: () {},
                ),
                const Divider(height: 1),
                ListTile(
                  title: const Text('Backup', style: TextStyle(fontSize: 13)),
                  subtitle: Text('Last backup: today, 3:00 AM', style: TextStyle(fontSize: 11.5, color: AppColors.steel)),
                  trailing: const Icon(Icons.chevron_right, size: 18),
                  onTap: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => session.logout(),
            icon: const Icon(Icons.logout, size: 18, color: AppColors.red),
            label: const Text('Sign Out', style: TextStyle(color: AppColors.red)),
            style: OutlinedButton.styleFrom(side: const BorderSide(color: AppColors.redSoft)),
          ),
        ],
      ),
    );
  }
}
