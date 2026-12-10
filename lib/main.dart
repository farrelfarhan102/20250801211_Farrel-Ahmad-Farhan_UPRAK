import 'package:flutter/material.dart';

// ============================================================
// Student Savings Goal - Paket 2 Set B - NIM 20250801211 (GANJIL)
// Bagian A (Layout, UX & Navigasi 5 halaman) dan B (Thematic Design)
// ============================================================

const String studentNim = '20250801211';
const String nim3 = '211'; // 3 digit terakhir NIM
const String studentName = 'Farrel Ahmad Farhan'; // TODO: ganti
const String studentClass = 'Kelas Kedua'; // TODO: sesuaikan
const int savingsTarget = 1000000;

/// Aturan NIM GANJIL: judul AppBar diawali '#[3DigitNIM] | '
String navTitle(String title) => '#$nim3 | $title';

// ---------------------------------------------------------------
// Model data sederhana (data contoh, disimpan di memori)
// ---------------------------------------------------------------
class SavingEntry {
  final int id;
  final String goalTitle;
  final int depositAmount;
  final double latitude;
  final double longitude;
  final bool isSimulated;

  const SavingEntry({
    required this.id,
    required this.goalTitle,
    required this.depositAmount,
    this.latitude = 0.0,
    this.longitude = 0.0,
    this.isSimulated = false,
  });
}

String formatRupiah(int v) {
  final s = v.abs().toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write('.');
    b.write(s[i]);
  }
  return '${v < 0 ? '-' : ''}Rp $b';
}

// ---------------------------------------------------------------
// Teks dua bahasa (pengubah bahasa ID/EN di halaman 5)
// ---------------------------------------------------------------
const Map<String, Map<String, String>> _texts = {
  'id': {
    'appTitle': 'Target Tabungan Mahasiswa',
    'subtitle': 'Catat setoran tabunganmu menuju target Rp 1.000.000',
    'start': 'Mulai Menabung',
    'list': 'Daftar Setoran',
    'summary': 'Ringkasan & Pengaturan',
    'add': 'Tambah Setoran',
    'detail': 'Detail Setoran',
    'total': 'Total Tabungan',
    'remaining': 'Sisa Target',
    'goal': 'Judul Target',
    'amount': 'Nominal Setoran',
    'location': 'Lokasi',
    'getLocation': 'Ambil Koordinat',
    'save': 'Simpan',
    'delete': 'Hapus',
    'darkMode': 'Mode Gelap',
    'language': 'Bahasa',
    'profile': 'Profil Mahasiswa',
    'achievement': 'Pencapaian Target',
    'name': 'Nama',
    'nim': 'NIM',
    'nimCat': 'Kategori NIM',
    'nimCatVal': 'Ganjil',
    'cls': 'Kelas',
    'required': 'Wajib diisi',
    'amountInvalid': 'Nominal harus berupa angka lebih dari 0',
    'saved': 'Setoran berhasil disimpan',
    'deleted': 'Setoran berhasil dihapus',
    'empty': 'Belum ada setoran',
    'simulated': 'Data simulasi',
    'lat': 'Lintang',
    'lng': 'Bujur',
    'locOk': 'Koordinat berhasil diambil',
    'enterGoal': 'Masukkan judul target',
    'enterAmount': 'Masukkan nominal setoran',
  },
  'en': {
    'appTitle': 'Student Savings Goal',
    'subtitle': 'Track your savings deposits toward the Rp 1,000,000 goal',
    'start': 'Start Saving',
    'list': 'Deposit List',
    'summary': 'Summary & Settings',
    'add': 'Add Deposit',
    'detail': 'Deposit Detail',
    'total': 'Total Savings',
    'remaining': 'Remaining Target',
    'goal': 'Goal Title',
    'amount': 'Deposit Amount',
    'location': 'Location',
    'getLocation': 'Get Coordinates',
    'save': 'Save',
    'delete': 'Delete',
    'darkMode': 'Dark Mode',
    'language': 'Language',
    'profile': 'Student Profile',
    'achievement': 'Target Achievement',
    'name': 'Name',
    'nim': 'Student ID (NIM)',
    'nimCat': 'NIM Category',
    'nimCatVal': 'Odd (Ganjil)',
    'cls': 'Class',
    'required': 'This field is required',
    'amountInvalid': 'Amount must be a number greater than 0',
    'saved': 'Deposit saved',
    'deleted': 'Deposit deleted',
    'empty': 'No deposits yet',
    'simulated': 'Simulated data',
    'lat': 'Latitude',
    'lng': 'Longitude',
    'locOk': 'Coordinates obtained',
    'enterGoal': 'Enter goal title',
    'enterAmount': 'Enter deposit amount',
  },
};

// ---------------------------------------------------------------
// State aplikasi (ChangeNotifier)
// ---------------------------------------------------------------
class AppState extends ChangeNotifier {
  /// Aturan NIM GANJIL: bahasa default Indonesia.
  String lang = 'id';
  ThemeMode themeMode = ThemeMode.light;
  bool loading = true;

  // Data contoh; nominal simulasi = id * 15000
  final List<SavingEntry> items = [
    for (var i = 1; i <= 5; i++)
      SavingEntry(
        id: i,
        goalTitle: const [
          'Tabungan Laptop',
          'Biaya Sertifikasi',
          'Dana Darurat',
          'Beli Buku Kuliah',
          'Tabungan Wisuda',
        ][i - 1],
        depositAmount: i * 15000,
        isSimulated: true,
      ),
  ];

  String t(String key) => _texts[lang]![key]!;

  int get total => items.fold(0, (s, e) => s + e.depositAmount);
  int get remaining => total >= savingsTarget ? 0 : savingsTarget - total;
  double get progress => total >= savingsTarget ? 1.0 : total / savingsTarget;

  /// Simulasi loading data awal (indikator loading).
  Future<void> load() async {
    loading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 800));
    loading = false;
    notifyListeners();
  }

  Future<void> add(String title, int amount, double lat, double lng) async {
    await Future.delayed(const Duration(milliseconds: 700)); // simulasi proses simpan
    final nextId = items.fold<int>(100, (m, e) => e.id > m ? e.id : m) + 1;
    items.add(SavingEntry(
      id: nextId,
      // Aturan NIM GANJIL: NIM dicantumkan pada judul data baru
      goalTitle: '$title [NIM $studentNim]',
      depositAmount: amount,
      latitude: lat,
      longitude: lng,
    ));
    notifyListeners();
  }

  void remove(int id) {
    items.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void toggleDark() {
    themeMode = themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners();
  }

  void setDark(bool v) {
    themeMode = v ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setLang(String l) {
    lang = l;
    notifyListeners();
  }
}

// ---------------------------------------------------------------
// Bagian B: Thematic Design - NIM GANJIL = Oranye (deepOrange / amber)
// ---------------------------------------------------------------
ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: Colors.deepOrange,
    brightness: brightness,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    appBarTheme: AppBarTheme(
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Colors.amber,
      foregroundColor: Colors.black87,
    ),
    inputDecorationTheme:
    const InputDecorationTheme(border: OutlineInputBorder()),
  );
}

void main() => runApp(SavingsApp(state: AppState()..load()));

class SavingsApp extends StatelessWidget {
  const SavingsApp({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: state,
      builder: (context, _) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: state.t('appTitle'),
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: state.themeMode,
        initialRoute: '/',
        // Named Routes + Navigator.push
        routes: {
          '/': (_) => SplashPage(state: state),
          '/home': (_) => MainShell(state: state),
          '/add': (_) => AddPage(state: state),
        },
        onGenerateRoute: (settings) {
          if (settings.name == '/detail') {
            final entry = settings.arguments as SavingEntry;
            return MaterialPageRoute(
              settings: settings,
              builder: (_) => DetailPage(state: state, entry: entry),
            );
          }
          return null;
        },
      ),
    );
  }
}

// ---------------------------------------------------------------
// Halaman 1: Splash / Onboarding
// ---------------------------------------------------------------
class SplashPage extends StatelessWidget {
  const SplashPage({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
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
                  state.t('appTitle'),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(state.t('subtitle'),
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 24),
                // Identitas NIM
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
                  label: Text(state.t('start')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------
// Kerangka utama: Navigation Drawer (aturan NIM GANJIL)
// Memuat Halaman 2 (Daftar Setoran) & Halaman 5 (Ringkasan & Pengaturan)
// ---------------------------------------------------------------
class MainShell extends StatefulWidget {
  const MainShell({super.key, required this.state});
  final AppState state;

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
    final s = widget.state;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        final isDark = Theme.of(context).brightness == Brightness.dark;
        return Scaffold(
          appBar: AppBar(
            title: Text(navTitle(s.t('appTitle'))),
            actions: [
              // Tombol switch Light / Dark Mode pada AppBar
              IconButton(
                tooltip: s.t('darkMode'),
                icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
                onPressed: s.toggleDark,
              ),
            ],
          ),
          drawer: Drawer(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                DrawerHeader(
                  decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Icon(Icons.savings, color: Colors.white, size: 40),
                      const SizedBox(height: 8),
                      Text(s.t('appTitle'),
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      const Text('NIM $studentNim',
                          style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.list_alt),
                  title: Text(s.t('list')),
                  selected: _index == 0,
                  onTap: () => _go(0),
                ),
                ListTile(
                  leading: const Icon(Icons.insights),
                  title: Text(s.t('summary')),
                  selected: _index == 1,
                  onTap: () => _go(1),
                ),
              ],
            ),
          ),
          body: _index == 0 ? HomePage(state: s) : SummaryPage(state: s),
          floatingActionButton: _index == 0
              ? FloatingActionButton(
            tooltip: s.t('add'),
            onPressed: () => Navigator.pushNamed(context, '/add'),
            child: const Icon(Icons.add),
          )
              : null,
        );
      },
    );
  }
}

// ---------------------------------------------------------------
// Halaman 2: Daftar Setoran (progres Total Tabungan + GridView 2 kolom)
// ---------------------------------------------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.state});
  final AppState state;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    if (state.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: Card(
            color: cs.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(state.t('total'),
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(formatRupiah(state.total),
                      style: Theme.of(context)
                          .textTheme
                          .headlineMedium
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: state.progress,
                      minHeight: 10,
                      color: Colors.amber.shade700,
                      backgroundColor: cs.surface,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text('${state.t('remaining')}: ${formatRupiah(state.remaining)}'),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: state.items.isEmpty
              ? Center(child: Text(state.t('empty')))
              : GridView.builder(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 88),
            // Aturan NIM GANJIL: GridView 2 kolom
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              mainAxisExtent: 190,
            ),
            itemCount: state.items.length,
            itemBuilder: (context, i) {
              final e = state.items[i];
              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => Navigator.pushNamed(context, '/detail',
                      arguments: e),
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
                              label: Text(state.t('simulated'),
                                  style: const TextStyle(fontSize: 11)),
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                            ),
                          ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                            tooltip: state.t('delete'),
                            icon: Icon(Icons.delete_outline,
                                color: cs.error),
                            onPressed: () {
                              state.remove(e.id);
                              ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(state.t('deleted'))));
                            },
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

// ---------------------------------------------------------------
// Halaman 3: Tambah Setoran Baru (form + tombol ambil koordinat LBS)
// ---------------------------------------------------------------
class AddPage extends StatefulWidget {
  const AddPage({super.key, required this.state});
  final AppState state;

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  double? _lat;
  double? _lng;
  bool _locLoading = false;
  bool _saving = false;

  AppState get s => widget.state;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  /// Tampilan tombol LBS. Pengambilan GPS sungguhan (geolocator) termasuk
  /// bagian D soal, jadi di sini memakai koordinat contoh (-6.1754, 106.8272).
  Future<void> _getLocation() async {
    setState(() => _locLoading = true);
    await Future.delayed(const Duration(milliseconds: 600));
    if (!mounted) return;
    setState(() {
      _lat = -6.1754;
      _lng = 106.8272;
      _locLoading = false;
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(s.t('locOk'))));
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    setState(() => _saving = true);
    await s.add(
      _titleCtrl.text.trim(),
      int.parse(_amountCtrl.text.trim()),
      _lat ?? 0.0,
      _lng ?? 0.0,
    );
    messenger.showSnackBar(SnackBar(content: Text(s.t('saved'))));
    navigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(navTitle(s.t('add')))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: InputDecoration(
                  labelText: s.t('goal'),
                  hintText: s.t('enterGoal'),
                ),
                // Validasi: tidak boleh kosong
                validator: (v) =>
                (v == null || v.trim().isEmpty) ? s.t('required') : null,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _amountCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: s.t('amount'),
                  hintText: s.t('enterAmount'),
                  prefixText: 'Rp ',
                ),
                // Validasi: tidak boleh kosong dan nominal > 0
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return s.t('required');
                  final n = int.tryParse(v.trim());
                  return (n == null || n <= 0) ? s.t('amountInvalid') : null;
                },
              ),
              const SizedBox(height: 16),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.my_location),
                  title: Text(s.t('location')),
                  subtitle: Text(_lat == null
                      ? '-'
                      : '${s.t('lat')}: ${_lat!.toStringAsFixed(5)}\n'
                      '${s.t('lng')}: ${_lng!.toStringAsFixed(5)}'),
                  trailing: _locLoading
                      ? const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(strokeWidth: 2))
                      : TextButton(
                      onPressed: _getLocation,
                      child: Text(s.t('getLocation'))),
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
                  label: Text(s.t('save')),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------
// Halaman 4: Detail Setoran (tujuan, nominal, koordinat)
// ---------------------------------------------------------------
class DetailPage extends StatelessWidget {
  const DetailPage({super.key, required this.state, required this.entry});
  final AppState state;
  final SavingEntry entry;

  Widget _tile(IconData icon, String label, String value) => ListTile(
    leading: Icon(icon),
    title: Text(label),
    subtitle: Text(value, style: const TextStyle(fontSize: 16)),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(navTitle(state.t('detail')))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _tile(Icons.flag, state.t('goal'), entry.goalTitle),
          _tile(Icons.payments, state.t('amount'),
              formatRupiah(entry.depositAmount)),
          if (entry.isSimulated)
            Padding(
              padding: const EdgeInsets.only(left: 56, bottom: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Chip(label: Text(state.t('simulated'))),
              ),
            ),
          _tile(
            Icons.place,
            state.t('location'),
            '${state.t('lat')}: ${entry.latitude}\n${state.t('lng')}: ${entry.longitude}',
          ),
          const SizedBox(height: 24),
          FilledButton.icon(
            style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.error),
            onPressed: () {
              final messenger = ScaffoldMessenger.of(context);
              state.remove(entry.id);
              messenger.showSnackBar(
                  SnackBar(content: Text(state.t('deleted'))));
              Navigator.pop(context);
            },
            icon: const Icon(Icons.delete),
            label: Text(state.t('delete')),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------
// Halaman 5: Ringkasan Target & Pengaturan
// ---------------------------------------------------------------
class SummaryPage extends StatelessWidget {
  const SummaryPage({super.key, required this.state});
  final AppState state;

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

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final percent = (state.progress * 100).toStringAsFixed(1);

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
                Text(state.t('achievement'),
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
                    value: state.progress,
                    minHeight: 12,
                    color: Colors.amber.shade700,
                    backgroundColor: cs.surface,
                  ),
                ),
                const SizedBox(height: 12),
                Text('${state.t('total')}: ${formatRupiah(state.total)}'),
                Text('${state.t('remaining')}: ${formatRupiah(state.remaining)}'),
                Text('Target: ${formatRupiah(savingsTarget)}'),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(state.t('language'), style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        SegmentedButton<String>(
          segments: const [
            ButtonSegment(value: 'id', label: Text('Indonesia')),
            ButtonSegment(value: 'en', label: Text('English')),
          ],
          selected: {state.lang},
          onSelectionChanged: (v) => state.setLang(v.first),
        ),
        const SizedBox(height: 8),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(state.t('darkMode')),
          value: state.themeMode == ThemeMode.dark,
          onChanged: state.setDark,
        ),
        const Divider(),
        Text(state.t('profile'), style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: 8),
        _row(state.t('name'), studentName),
        _row(state.t('nim'), studentNim),
        _row(state.t('nimCat'), state.t('nimCatVal')),
        _row(state.t('cls'), studentClass),
      ],
    );
  }
}