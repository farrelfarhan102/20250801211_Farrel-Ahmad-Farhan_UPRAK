import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../logic/savings_logic.dart';
import '../models/saving_entry.dart';
import '../services/savings_controller.dart';

/// Halaman 2: Daftar setoran + progres total (GridView 2 kolom, NIM GANJIL).
class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.controller});
  final SavingsController controller;

  Future<void> _delete(BuildContext context, SavingEntry e) async {
    final l = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await controller.remove(e.id);
      messenger.showSnackBar(SnackBar(content: Text(l.depositDeleted)));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l.actionFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;

    if (controller.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    final items = controller.items;
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Card(
              color: cs.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.totalSavings,
                        style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 4),
                    Text(formatRupiah(totalSavings(items)),
                        style: Theme.of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progressFraction(items),
                        minHeight: 10,
                        color: Colors.amber.shade700,
                        backgroundColor: cs.surface,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('${l.remainingTarget}: ${formatRupiah(remainingTarget(items))}'),
                  ],
                ),
              ),
            ),
          ),
        ),
        if (controller.loadFailed)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(l.loadError, style: TextStyle(color: cs.error)),
            ),
          ),
        if (items.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text(l.noData)),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 88),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // aturan NIM GANJIL: GridView 2 kolom
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                mainAxisExtent: 190,
              ),
              itemCount: items.length,
              itemBuilder: (context, i) {
                final e = items[i];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () =>
                        Navigator.pushNamed(context, '/detail', arguments: e),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(e.goalTitle,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w600)),
                          ),
                          Text(formatRupiah(e.depositAmount),
                              style: TextStyle(
                                  color: cs.primary,
                                  fontWeight: FontWeight.bold)),
                          if (e.isSimulated)
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Chip(
                                label: Text(l.simulatedData,
                                    style: const TextStyle(fontSize: 11)),
                                visualDensity: VisualDensity.compact,
                                padding: EdgeInsets.zero,
                              ),
                            ),
                          Align(
                            alignment: Alignment.centerRight,
                            child: IconButton(
                              tooltip: l.delete,
                              icon: Icon(Icons.delete_outline, color: cs.error),
                              onPressed: () => _delete(context, e),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }
}
