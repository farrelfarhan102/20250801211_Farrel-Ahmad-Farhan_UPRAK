import 'package:flutter/material.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../logic/savings_logic.dart';
import '../models/saving_entry.dart';
import '../services/savings_controller.dart';

/// Halaman 4: Detail setoran (tujuan, nominal, koordinat LBS).
class DetailPage extends StatefulWidget {
  const DetailPage({super.key, required this.controller, required this.entry});
  final SavingsController controller;
  final SavingEntry entry;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool _deleting = false;

  Future<void> _delete() async {
    final l = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() => _deleting = true);
    try {
      await widget.controller.remove(widget.entry.id);
      messenger.showSnackBar(SnackBar(content: Text(l.depositDeleted)));
      navigator.pop();
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l.actionFailed)));
      if (mounted) setState(() => _deleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    final e = widget.entry;
    return Scaffold(
      appBar: AppBar(title: Text(navTitle(l.depositDetail))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _tile(Icons.flag, l.goalTitle, e.goalTitle),
          _tile(Icons.payments, l.depositAmount, formatRupiah(e.depositAmount)),
          if (e.isSimulated)
            Padding(
              padding: const EdgeInsets.only(left: 56, bottom: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Chip(label: Text(l.simulatedData)),
              ),
            ),
          _tile(
            Icons.place,
            l.location,
            '${l.latitude}: ${e.latitude}\n${l.longitude}: ${e.longitude}',
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error),
            onPressed: _deleting ? null : _delete,
            icon: _deleting
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2))
                : const Icon(Icons.delete),
            label: Text(l.delete),
          ),
        ],
      ),
    );
  }

  Widget _tile(IconData icon, String label, String value) => ListTile(
        leading: Icon(icon),
        title: Text(label),
        subtitle: Text(value, style: const TextStyle(fontSize: 16)),
      );
}
