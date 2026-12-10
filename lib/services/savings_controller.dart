import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../config.dart';
import '../models/saving_entry.dart';
import 'savings_repository.dart';

class SavingsController extends ChangeNotifier {
  SavingsController(this.repo);

  final SavingsRepository repo;

  List<SavingEntry> items = [];
  bool loading = false;
  bool loadFailed = false;

  /// Aturan NIM GANJIL: bahasa default Indonesia.
  Locale locale = const Locale('id');
  ThemeMode themeMode = ThemeMode.light;

  /// Alur sinkronisasi: muat data lokal dulu; bila kosong ambil 5 data awal
  /// dari API GET lalu simpan ke savings.json.
  Future<void> init() async {
    loading = true;
    loadFailed = false;
    notifyListeners();
    try {
      items = await repo.loadLocal();
      if (items.isEmpty) {
        items = await repo.fetchInitial();
        await repo.saveLocal(items);
      }
    } catch (_) {
      loadFailed = true;
    }
    loading = false;
    notifyListeners();
  }

  /// Tambah setoran: HTTP POST, lalu simpan ke database lokal.
  /// Aturan NIM GANJIL: NIM dicantumkan pada JUDUL data baru.
  Future<void> add(
      String title, int amount, double lat, double lng) async {
    final nextId = math.max(100, items.fold<int>(0, (m, e) => math.max(m, e.id))) + 1;
    final entry = SavingEntry(
      id: nextId,
      goalTitle: '$title [NIM $studentNim]',
      depositAmount: amount,
      latitude: lat,
      longitude: lng,
    );
    await repo.postEntry(entry); // JSONPlaceholder tidak benar-benar menyimpan
    items = [...items, entry];
    notifyListeners();
    await repo.saveLocal(items);
  }

  /// Hapus setoran: HTTP DELETE berdasarkan ID, lalu update database lokal.
  Future<void> remove(int id) async {
    await repo.deleteEntry(id);
    items = items.where((e) => e.id != id).toList();
    notifyListeners();
    await repo.saveLocal(items);
  }

  void toggleDark() {
    themeMode = themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setDark(bool v) {
    themeMode = v ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setLocale(Locale l) {
    locale = l;
    notifyListeners();
  }
}
