import 'package:flutter/material.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../services/savings_controller.dart';

/// Halaman 1: Splash / Onboarding (identitas NIM + tombol mulai menabung).
class SplashPage extends StatelessWidget {
  const SplashPage({super.key, required this.controller});
  final SavingsController controller;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [cs.primary, Colors.amber.shade600],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.savings, size: 96, color: Colors.white),
                const SizedBox(height: 16),
                Text(
                  l.appTitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  l.splashSubtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 24),
                Text('NIM $studentNim  (#$nim3)',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600)),
                const SizedBox(height: 32),
                FilledButton.icon(
                  style: FilledButton.styleFrom(
                      backgroundColor: Colors.white, foregroundColor: cs.primary),
                  onPressed: () =>
                      Navigator.pushReplacementNamed(context, '/home'),
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(l.startSaving),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
