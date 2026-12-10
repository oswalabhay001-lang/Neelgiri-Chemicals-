import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/state/session.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/login_screen.dart';
import 'features/shell/main_shell.dart';

class NeelgiriApp extends StatelessWidget {
  const NeelgiriApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SessionController(),
      child: Consumer<SessionController>(
        builder: (context, session, _) {
          return MaterialApp(
            title: 'OneERP · Neelgiri Polyplast',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: session.themeMode,
            home: session.isAuthenticated ? const MainShell() : const LoginScreen(),
          );
        },
      ),
    );
  }
}
