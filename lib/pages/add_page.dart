import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../config.dart';
import '../l10n/app_localizations.dart';
import '../services/location_service.dart';
import '../services/savings_controller.dart';

/// Halaman 3: Tambah setoran baru (form + ambil koordinat LBS).
class AddPage extends StatefulWidget {
  const AddPage({super.key, required this.controller});
  final SavingsController controller;

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  LocationResult? _loc;
  bool _locLoading = false;
  bool _saving = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _getLocation() async {
    setState(() => _locLoading = true);
    final r = await getCurrentLocation();
    if (!mounted) return;
    setState(() {
      _loc = r;
      _locLoading = false;
    });
    final l = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(r.usedFallback ? l.locationFallback : l.locationObtained)));
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final l = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() => _saving = true);
    try {
      _loc ??= await getCurrentLocation();
      await widget.controller.add(
        _titleCtrl.text.trim(),
        int.parse(_amountCtrl.text.trim()),
        _loc!.latitude,
        _loc!.longitude,
      );
      messenger.showSnackBar(SnackBar(content: Text(l.depositSaved)));
      navigator.pop();
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l.actionFailed)));
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(navTitle(l.addDeposit))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: InputDecoration(
                  labelText: l.goalTitle,
                  hintText: l.enterGoalTitle,
                  border: const OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? l.fieldRequired : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amountCtrl,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: InputDecoration(
                  labelText: l.depositAmount,
                  hintText: l.enterDepositAmount,
                  prefixText: 'Rp ',
                  border: const OutlineInputBorder(),
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return l.fieldRequired;
                  final n = int.tryParse(v.trim());
                  return (n == null || n <= 0) ? l.amountInvalid : null;
                },
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.my_location),
                  title: Text(l.location),
                  subtitle: Text(_loc == null
                      ? '-'
                      : '${l.latitude}: ${_loc!.latitude.toStringAsFixed(5)}\n'
                          '${l.longitude}: ${_loc!.longitude.toStringAsFixed(5)}'),
                  trailing: _locLoading
                      ? const SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : TextButton(
                          onPressed: _getLocation, child: Text(l.getLocation)),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _saving ? null : _submit,
                  icon: _saving
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.save),
                  label: Text(l.save),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
