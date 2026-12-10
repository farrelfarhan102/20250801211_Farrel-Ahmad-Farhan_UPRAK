// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Target Tabungan Mahasiswa';

  @override
  String get startSaving => 'Mulai Menabung';

  @override
  String get splashSubtitle =>
      'Catat setoran tabunganmu menuju target Rp 1.000.000';

  @override
  String get savingsList => 'Daftar Setoran';

  @override
  String get summarySettings => 'Ringkasan & Pengaturan';

  @override
  String get addDeposit => 'Tambah Setoran';

  @override
  String get depositDetail => 'Detail Setoran';

  @override
  String get delete => 'Hapus';

  @override
  String get totalSavings => 'Total Tabungan';

  @override
  String get goalTitle => 'Judul Target';

  @override
  String get depositAmount => 'Nominal Setoran';

  @override
  String get remainingTarget => 'Sisa Target';

  @override
  String get location => 'Lokasi';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get enterGoalTitle => 'Masukkan judul target';

  @override
  String get enterDepositAmount => 'Masukkan nominal setoran';

  @override
  String get getLocation => 'Ambil Lokasi';

  @override
  String get save => 'Simpan';

  @override
  String get achievement => 'Pencapaian Target';

  @override
  String get language => 'Bahasa';

  @override
  String get profile => 'Profil Mahasiswa';

  @override
  String get profileName => 'Nama';

  @override
  String get profileNim => 'NIM';

  @override
  String get profileNimCategory => 'Kategori NIM';

  @override
  String get profileClass => 'Kelas';

  @override
  String get nimOdd => 'Ganjil';

  @override
  String get simulatedData => 'Data simulasi';

  @override
  String get fieldRequired => 'Wajib diisi';

  @override
  String get amountInvalid => 'Nominal harus berupa angka lebih dari 0';

  @override
  String get depositSaved => 'Setoran berhasil disimpan';

  @override
  String get depositDeleted => 'Setoran berhasil dihapus';

  @override
  String get loadError => 'Gagal memuat data dari server';

  @override
  String get actionFailed => 'Aksi gagal, silakan coba lagi';

  @override
  String get noData => 'Belum ada setoran';

  @override
  String get locationFallback =>
      'Izin/GPS tidak tersedia, memakai koordinat kampus (fallback)';

  @override
  String get locationObtained => 'Lokasi berhasil diambil';

  @override
  String get latitude => 'Lintang';

  @override
  String get longitude => 'Bujur';
}
