import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const InspeksiNavigasiApp());
}

/// Model Dataset Uji Kelompok 12
class TiketInspeksi {
  final String kodeTiket;
  final String lokasi;
  final String prioritas;
  final String status;
  final String catatan;

  const TiketInspeksi({
    required this.kodeTiket,
    required this.lokasi,
    required this.prioritas,
    required this.status,
    required this.catatan,
  });

  TiketInspeksi copyWith({String? status, String? catatan}) {
    return TiketInspeksi(
      kodeTiket: kodeTiket,
      lokasi: lokasi,
      prioritas: prioritas,
      status: status ?? this.status,
      catatan: catatan ?? this.catatan,
    );
  }
}

/// Argumen terstruktur untuk Named Route (Skenario B)
class DetailTiketArgs {
  final TiketInspeksi tiket;
  final String modeSkenario;

  const DetailTiketArgs({required this.tiket, required this.modeSkenario});
}

class InspeksiNavigasiApp extends StatelessWidget {
  const InspeksiNavigasiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Eksperimen Activities & Intents - Kelompok 12',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF263B8B)),
        useMaterial3: true,
      ),
      // Konfigurasi Named Routes untuk Skenario B
      initialRoute: '/',
      routes: {
        '/': (context) => const DaftarTiketPage(),
        '/detail-tiket': (context) {
          final args =
              ModalRoute.of(context)!.settings.arguments as DetailTiketArgs;
          return DetailTiketPage(
            tiket: args.tiket,
            modeSkenario: args.modeSkenario,
            kembaliDenganResult: true,
          );
        },
      },
    );
  }
}

class DaftarTiketPage extends StatefulWidget {
  const DaftarTiketPage({super.key});

  @override
  State<DaftarTiketPage> createState() => _DaftarTiketPageState();
}

class _DaftarTiketPageState extends State<DaftarTiketPage> {
  // Dataset Awal Kelompok 12 (4 Tiket Inspeksi)
  final List<TiketInspeksi> _initialDataset = const [
    TiketInspeksi(
      kodeTiket: 'INSP-101',
      lokasi: 'Gudang Utama Blok A',
      prioritas: 'Tinggi',
      status: 'Pending',
      catatan: 'Pengecekan panel kelistrikan & APAR',
    ),
    TiketInspeksi(
      kodeTiket: 'INSP-102',
      lokasi: 'Area Produksi Lantai 2',
      prioritas: 'Sedang',
      status: 'Pending',
      catatan: 'Audit jalur evakuasi darurat',
    ),
    TiketInspeksi(
      kodeTiket: 'INSP-103',
      lokasi: 'Ruang Server & Genset',
      prioritas: 'Tinggi',
      status: 'Terverifikasi',
      catatan: 'Suhu ruang server stabil 20°C',
    ),
    TiketInspeksi(
      kodeTiket: 'INSP-104',
      lokasi: 'Pos Keamanan Gerbang Timur',
      prioritas: 'Rendah',
      status: 'Pending',
      catatan: 'Verifikasi log akses kendaraan',
    ),
  ];

  late List<TiketInspeksi> _daftarTiket;
  final List<String> _logNavigasi = [];

  @override
  void initState() {
    super.initState();
    _resetDataset();
  }

  void _resetDataset() {
    setState(() {
      _daftarTiket = List<TiketInspeksi>.from(_initialDataset);
      _logNavigasi.clear();
      _logNavigasi.add(
        '[INIT] Dataset INSP-101..INSP-104 dimuat ke state awal.',
      );
    });
  }

  void _tambahLog(String pesan) {
    setState(() {
      _logNavigasi.insert(0, pesan);
    });
  }

  /// SKENARIO A: Navigasi langsung MaterialPageRoute + pop() tanpa return result
  Future<void> _jalankanSkenarioA(int index) async {
    final tiket = _daftarTiket[index];
    _tambahLog(
      '[SKENARIO A] Navigator.push(MaterialPageRoute) -> ${tiket.kodeTiket} (Status awal: ${tiket.status})',
    );

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailTiketPage(
          tiket: tiket,
          modeSkenario: 'Skenario A (MaterialPageRoute - Tanpa Return Value)',
          kembaliDenganResult: false,
        ),
      ),
    );

    // Tidak ada objek hasil yang diterima kembali dari layar detail
    _tambahLog(
      '[SKENARIO A] Kembali ke DaftarTiketPage. Nilai balik = null | Status di daftar tetap: ${_daftarTiket[index].status}',
    );
  }

  /// SKENARIO B: Named Route (/detail-tiket) + Arguments + await Return Result
  Future<void> _jalankanSkenarioB(int index) async {
    final tiket = _daftarTiket[index];
    _tambahLog(
      '[SKENARIO B] Navigator.pushNamed("/detail-tiket") -> ${tiket.kodeTiket} (Status awal: ${tiket.status})',
    );

    final result = await Navigator.pushNamed(
      context,
      '/detail-tiket',
      arguments: DetailTiketArgs(
        tiket: tiket,
        modeSkenario: 'Skenario B (Named Route + Return Result)',
      ),
    );

    if (result != null && result is TiketInspeksi) {
      setState(() {
        _daftarTiket[index] = result;
      });
      _tambahLog(
        '[SKENARIO B] Hasil diterima (${result.kodeTiket}) -> Status di daftar terbarui menjadi: ${result.status}',
      );
    } else {
      _tambahLog('[SKENARIO B] Layar ditutup tanpa perubahan (result = null).');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelompok 12: Activities & Intents'),
        actions: [
          IconButton(
            tooltip: 'Reset Dataset',
            onPressed: _resetDataset,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: const Color(0xFF263B8B).withValues(alpha: 0.08),
            padding: const EdgeInsets.all(12),
            child: const Text(
              'Uji Perbandingan: Tekan tombol Skenario A (tanpa nilai balik) atau Skenario B (Named Route + nilai balik) pada tiket yang sama.',
              style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            flex: 3,
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: _daftarTiket.length,
              itemBuilder: (context, index) {
                final item = _daftarTiket[index];
                final isVerified = item.status == 'Terverifikasi';
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                '${item.kodeTiket} • ${item.lokasi}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Chip(
                              label: Text(
                                item.status,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                ),
                              ),
                              backgroundColor: isVerified
                                  ? Colors.green.shade700
                                  : const Color(0xFFF26122),
                              padding: EdgeInsets.zero,
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Prioritas: ${item.prioritas} | Catatan: ${item.catatan}',
                          style: const TextStyle(fontSize: 12.5),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => _jalankanSkenarioA(index),
                                child: const Text(
                                  'Uji Skenario A',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF263B8B),
                                  foregroundColor: Colors.white,
                                ),
                                onPressed: () => _jalankanSkenarioB(index),
                                child: const Text(
                                  'Uji Skenario B',
                                  style: TextStyle(fontSize: 12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity,
              color: Colors.grey.shade900,
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'LOG EKSPERIMEN NAVIGASI & STATE:',
                    style: TextStyle(
                      color: Colors.amber,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Expanded(
                    child: ListView.builder(
                      itemCount: _logNavigasi.length,
                      itemBuilder: (context, idx) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(
                          _logNavigasi[idx],
                          style: const TextStyle(
                            color: Colors.white,
                            fontFamily: 'monospace',
                            fontSize: 11.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailTiketPage extends StatefulWidget {
  final TiketInspeksi tiket;
  final String modeSkenario;
  final bool kembaliDenganResult;

  const DetailTiketPage({
    super.key,
    required this.tiket,
    required this.modeSkenario,
    required this.kembaliDenganResult,
  });

  @override
  State<DetailTiketPage> createState() => _DetailTiketPageState();
}

class _DetailTiketPageState extends State<DetailTiketPage> {
  late String _statusDipilih;
  late TextEditingController _catatanController;

  @override
  void initState() {
    super.initState();
    _statusDipilih = widget.tiket.status;
    _catatanController = TextEditingController(text: widget.tiket.catatan);
  }

  @override
  void dispose() {
    _catatanController.dispose();
    super.dispose();
  }

  void _simpanDanKembali() {
    final tiketDiperbarui = widget.tiket.copyWith(
      status: _statusDipilih,
      catatan: _catatanController.text.trim(),
    );

    if (widget.kembaliDenganResult) {
      // Skenario B: Mengirim hasil pembaruan kembali ke layar pemanggil
      Navigator.pop(context, tiketDiperbarui);
    } else {
      // Skenario A: Menutup halaman tanpa membawa nilai balik
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail ${widget.tiket.kodeTiket}')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Mode Aktif: ${widget.modeSkenario}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Kode Tiket: ${widget.tiket.kodeTiket}',
              style: const TextStyle(fontSize: 16),
            ),
            Text(
              'Lokasi: ${widget.tiket.lokasi}',
              style: const TextStyle(fontSize: 15),
            ),
            Text(
              'Prioritas: ${widget.tiket.prioritas}',
              style: const TextStyle(fontSize: 15),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _statusDipilih,
              decoration: const InputDecoration(
                labelText: 'Ubah Status Inspeksi',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(value: 'Pending', child: Text('Pending')),
                DropdownMenuItem(
                  value: 'Terverifikasi',
                  child: Text('Terverifikasi'),
                ),
              ],
              onChanged: (val) {
                if (val != null) {
                  setState(() => _statusDipilih = val);
                }
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _catatanController,
              decoration: const InputDecoration(
                labelText: 'Catatan Inspeksi',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _simpanDanKembali,
                icon: const Icon(Icons.check),
                label: Text(
                  widget.kembaliDenganResult
                      ? 'Simpan & Kembalikan Result (Skenario B)'
                      : 'Simpan & Pop Tanpa Result (Skenario A)',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
