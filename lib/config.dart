/// Konfigurasi identitas & konstanta aplikasi (Paket 2 Set B, NIM Ganjil).
const String studentNim = '20250801211';
const String nim3 = '211'; // 3 digit terakhir NIM
const String studentName = 'Nama Lengkap Mahasiswa'; // TODO: ganti nama lengkap
const String studentClass = 'Kelas Kedua'; // TODO: sesuaikan kelas

const int savingsTarget = 1000000;
const String apiBase = 'https://jsonplaceholder.typicode.com';

/// Koordinat fallback "kampus" bila izin lokasi ditolak / emulator tanpa GPS.
const double fallbackLat = -6.1754;
const double fallbackLng = 106.8272;

/// Judul AppBar aturan NIM GANJIL: '#[3DigitNIM] | [Judul]'
String navTitle(String title) => '#$nim3 | $title';
