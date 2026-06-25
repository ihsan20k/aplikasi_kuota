import 'package:flutter/material.dart';
import '../models/paket.dart';
import '../models/transaksi.dart';
import '../widgets/paket_card.dart';
import 'detail_paket_screen.dart';

class InternetScreen extends StatelessWidget {
  const InternetScreen({super.key});

  final List<Paket> bronet1Hari = const [
    Paket(
      nama: 'BRONET 15GB 1hr',
      kategori: 'Internet',
      deskripsi: 'Kuota internet BRONET 15GB aktif 1 hari.',
      harga: 8500,
      masaAktif: 1,
      iconText: '15\nGB',
    ),
    Paket(
      nama: 'BRONET 8GB 1hr',
      kategori: 'Internet',
      deskripsi: 'Kuota internet BRONET 8GB aktif 1 hari.',
      harga: 8000,
      masaAktif: 1,
      iconText: '8\nGB',
    ),
    Paket(
      nama: 'BRONET 6GB 1hr',
      kategori: 'Internet',
      deskripsi: 'Kuota internet BRONET 6GB aktif 1 hari.',
      harga: 7000,
      masaAktif: 1,
      iconText: '6\nGB',
    ),
  ];

  final List<Paket> bronet2Hari = const [
    Paket(
      nama: 'BRONET 13GB 2hr',
      kategori: 'Internet',
      deskripsi: 'Kuota internet BRONET 13GB aktif 2 hari.',
      harga: 15000,
      masaAktif: 2,
      iconText: '13\nGB',
    ),
    Paket(
      nama: 'BRONET 7GB + Kuota di kotamu',
      kategori: 'Internet',
      deskripsi: 'Kuota internet 7GB + bonus kuota lokal aktif 2 hari.',
      harga: 11000,
      masaAktif: 2,
      iconText: '7.5\nGB',
    ),
    Paket(
      nama: 'BRONET 5GB 2hr',
      kategori: 'Internet',
      deskripsi: 'Kuota internet BRONET 5GB aktif 2 hari.',
      harga: 9500,
      masaAktif: 2,
      iconText: '5\nGB',
    ),
  ];

  String formatRupiah(int angka) {
    final text = angka.toString();
    String hasil = '';
    int hitung = 0;

    for (int i = text.length - 1; i >= 0; i--) {
      hasil = text[i] + hasil;
      hitung++;

      if (hitung == 3 && i != 0) {
        hasil = '.$hasil';
        hitung = 0;
      }
    }

    return 'Rp$hasil';
  }

  Future<void> bukaDetail(BuildContext context, Paket paket) async {
    final transaksi = await Navigator.push<Transaksi>(
      context,
      MaterialPageRoute(builder: (_) => DetailPaketScreen(paket: paket)),
    );

    if (transaksi != null && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${paket.nama} berhasil masuk riwayat transaksi'),
        ),
      );
      Navigator.pop(context, transaksi);
    }
  }

  Widget buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 170,
      decoration: const BoxDecoration(color: Color(0xFFEFF6FF)),
      child: Stack(
        children: [
          Positioned(
            left: 8,
            top: 8,
            child: IconButton(
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: Color(0xFF0F172A),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const Positioned(
            left: 32,
            bottom: 38,
            child: Text(
              'KUOTA BRONET',
              style: TextStyle(
                color: Color(0xFF111827),
                fontSize: 28,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
          ),
          Positioned(
            right: 42,
            top: 36,
            child: Transform.rotate(
              angle: -0.12,
              child: Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(
                  color: const Color(0xFF60A5FA),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Center(
                  child: Text(
                    'GB',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            right: 12,
            top: 18,
            child: Transform.rotate(
              angle: 0.12,
              child: Container(
                width: 92,
                height: 92,
                decoration: BoxDecoration(
                  color: const Color(0xFF2563EB),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.language,
                  color: Colors.white,
                  size: 54,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSection(
    BuildContext context, {
    required String title,
    required List<Paket> paket,
  }) {
    return Padding(
      padding: const EdgeInsets.only(top: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              title,
              style: const TextStyle(
                color: Color(0xFF1E3A8A),
                fontSize: 22,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 245,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              scrollDirection: Axis.horizontal,
              itemCount: paket.length,
              separatorBuilder: (context, index) => const SizedBox(width: 18),
              itemBuilder: (context, index) {
                final item = paket[index];

                return SizedBox(
                  width: 190,
                  child: PaketCard(
                    paket: item,
                    harga: formatRupiah(item.harga),
                    onTap: () => bukaDetail(context, item),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              buildHeader(context),
              buildSection(context, title: 'Bronet 1 Hari', paket: bronet1Hari),
              buildSection(context, title: 'Bronet 2 Hari', paket: bronet2Hari),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}
