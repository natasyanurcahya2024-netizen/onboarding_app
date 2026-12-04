import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/prefs_service.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _logout(BuildContext context) async {
    await PrefsService.clearSession();
    if (!context.mounted) return;
    context.go('/login');
  }

  Future<void> _reset(BuildContext context) async {
    await PrefsService.resetAll();
    if (!context.mounted) return;
    context.go('/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    final nama = PrefsService.getUsername() ?? '-';
    final loginAt = PrefsService.getLoginAt();
    final initial = nama.isNotEmpty ? nama[0].toUpperCase() : '?';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Beranda'),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 40,
              child: Text(initial, style: const TextStyle(fontSize: 32)),
            ),
            const SizedBox(height: 16),
            Text(
              'Halo, $nama!',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            if (loginAt != null)
              Text('Login sejak ${loginAt.toLocal()}'.split('.').first),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: ValueListenableBuilder<ThemeMode>(
                valueListenable: PrefsService.themeMode,
                builder: (context, mode, _) {
                  return SwitchListTile(
                    title: const Text('Dark Mode'),
                    value: mode == ThemeMode.dark,
                    onChanged: (v) => PrefsService.setDarkMode(v),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            TextButton.icon(
              onPressed: () => _reset(context),
              icon: const Icon(Icons.restart_alt),
              label: const Text('Reset semua data (uji ulang)'),
            ),
          ],
        ),
      ),
    );
  }
}
