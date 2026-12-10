import 'package:flutter/material.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../services/savings_controller.dart';
import 'home_page.dart';
import 'summary_page.dart';

/// Kerangka halaman utama dengan Navigation Drawer (aturan NIM GANJIL).
/// Memuat Halaman 2 (Daftar Setoran) dan Halaman 5 (Ringkasan & Pengaturan).
class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.controller});
  final SavingsController controller;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _go(int i) {
    Navigator.pop(context); // tutup drawer
    setState(() => _index = i);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        // Aturan NIM GANJIL: '#[3DigitNIM] | [Judul]'
        title: Text(navTitle(l.appTitle)),
        actions: [
          IconButton(
            tooltip: l.darkMode,
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.controller.toggleDark,
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration:
                  BoxDecoration(color: Theme.of(context).colorScheme.primary),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const Icon(Icons.savings, color: Colors.white, size: 40),
                  const SizedBox(height: 8),
                  Text(l.appTitle,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                  Text('NIM $studentNim',
                      style: const TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.list_alt),
              title: Text(l.savingsList),
              selected: _index == 0,
              onTap: () => _go(0),
            ),
            ListTile(
              leading: const Icon(Icons.insights),
              title: Text(l.summarySettings),
              selected: _index == 1,
              onTap: () => _go(1),
            ),
          ],
        ),
      ),
      body: ListenableBuilder(
        listenable: widget.controller,
        builder: (context, _) => _index == 0
            ? HomePage(controller: widget.controller)
            : SummaryPage(controller: widget.controller),
      ),
      floatingActionButton: _index == 0
          ? FloatingActionButton(
              tooltip: l.addDeposit,
              onPressed: () => Navigator.pushNamed(context, '/add'),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}
