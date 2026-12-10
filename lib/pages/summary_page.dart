import 'package:flutter/material.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../logic/savings_logic.dart';
import '../services/savings_controller.dart';

/// Halaman 5: Ringkasan target & pengaturan (bahasa, tema, profil).
class SummaryPage extends StatelessWidget {
  const SummaryPage({super.key, required this.controller});
  final SavingsController controller;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final items = controller.items;
    final percent = (progressFraction(items) * 100).toStringAsFixed(1);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: cs.primaryContainer,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.achievement,
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                Text('$percent%',
                    style: Theme.of(context)
                        .textTheme
                        .displaySmall
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progressFraction(items),
                    minHeight: 12,
                    color: Colors.amber.shade700,
                    backgroundColor: cs.surface,
                  ),
                ),
                const SizedBox(height: 12),
                Text('${l.totalSavings}: ${formatRupiah(totalSavings(items))}'),
                Text('${l.remainingTarget}: ${formatRupiah(remainingTarget(items))}'),
                Text('Target: ${formatRupiah(savingsTarget)}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(l.language, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'id', label: Text('Indonesia')),
            ButtonSegment(value: 'en', label: Text('English')),
          ],
          selected: {controller.locale.languageCode},
          onSelectionChanged: (s) => controller.setLocale(Locale(s.first)),
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.darkMode),
          value: controller.themeMode == ThemeMode.dark,
          onChanged: controller.setDark,
        ),
        const Divider(),
        Text(l.profile, style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        _row(l.profileName, studentName),
        _row(l.profileNim, studentNim),
        _row(l.profileNimCategory, l.nimOdd),
        _row(l.profileClass, studentClass),
      ],
    );
  }

  Widget _row(String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(width: 130, child: Text(k)),
            Expanded(
                child: Text(v,
                    style: const TextStyle(fontWeight: FontWeight.w600))),
          ],
        ),
      );
}
