import 'package:flutter/material.dart';
import '../models/paket.dart';
import '../models/transaksi.dart';
import '../widgets/category_item.dart';
import '../widgets/paket_card.dart';
import 'detail_paket_screen.dart';
import 'history_screen.dart';
import 'internet_screen.dart';
import 'pulsa_screen.dart';
import 'profile_screen.dart';
import 'wallet_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Paket> paketList = const [
    Paket(
        nama: 'BRONET 24Jam',
        kategori: 'Bronet 5G',
        deskripsi: 'Kuota utama 65GB + bonus 5G untuk 28 hari.',
        harga: 100000,
        masaAktif: 28,
        iconText: '65\nGB'),
    Paket(
        nama: 'BRONET 100GB',
        kategori: 'Bronet 5G',
        deskripsi: 'Kuota utama 100GB + bonus 5G untuk 28 hari.',
        harga: 125000,
        masaAktif: 28,
        iconText: '100\nGB'),
    Paket(
        nama: 'BRONET 150GB',
        kategori: 'Bronet 5G',
        deskripsi:
            'Kuota besar 150GB cocok untuk streaming dan belajar online.',
        harga: 150000,
        masaAktif: 28,
        iconText: '150\nGB'),
    Paket(
        nama: 'BRONET 25GB',
        kategori: 'Internet',
        deskripsi: 'Paket internet hemat 25GB aktif 14 hari.',
        harga: 50000,
        masaAktif: 14,
        iconText: '25\nGB'),
    Paket(
        nama: 'BRONET 36GB',
        kategori: 'Internet',
        deskripsi: 'Paket internet 36GB aktif 14 hari.',
        harga: 60000,
        masaAktif: 14,
        iconText: '36\nGB'),
    Paket(
        nama: 'BRONET 48GB',
        kategori: 'Internet',
        deskripsi: 'Paket internet 48GB aktif 14 hari.',
        harga: 70000,
        masaAktif: 14,
        iconText: '48\nGB'),
    Paket(
        nama: 'Pulsa 25K',
        kategori: 'Pulsa',
        deskripsi: 'Isi ulang pulsa reguler sebesar 25 ribu.',
        harga: 25000,
        masaAktif: 30,
        iconText: '25K'),
    Paket(
        nama: 'Pulsa 50K',
        kategori: 'Pulsa',
        deskripsi: 'Isi ulang pulsa reguler sebesar 50 ribu.',
        harga: 50000,
        masaAktif: 45,
        iconText: '50K'),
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

  @override
  Widget build(BuildContext context) {
    final pages = [
      buildHomePage(),
      const HistoryScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        indicatorColor: const Color(0xFFBFDBFE),
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              selectedIcon: Icon(Icons.receipt_long),
              label: 'Riwayat'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'Profil'),
        ],
      ),
    );
  }

  Widget buildHomePage() {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: buildHeader()),
          SliverToBoxAdapter(child: buildSearchBox()),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Pilih Kategori Paket',
                      style:
                          TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
                  Text('LIHAT SEMUA',
                      style: TextStyle(
                          color: Color(0xFF2563EB),
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(child: buildCategories()),
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 24, 20, 12),
              child: Text('Terlaris Kamu Aktifkan',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900)),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 230,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                scrollDirection: Axis.horizontal,
                itemCount: paketList.length,
                separatorBuilder: (context, index) => const SizedBox(width: 14),
                itemBuilder: (context, index) {
                  final paket = paketList[index];
                  return SizedBox(
                    width: 180,
                    child: PaketCard(
                      paket: paket,
                      harga: formatRupiah(paket.harga),
                      onTap: () async {
                        final transaksi = await Navigator.push<Transaksi>(
                          context,
                          MaterialPageRoute(
                              builder: (_) => DetailPaketScreen(paket: paket)),
                        );
                        if (transaksi != null && mounted) {
                          setState(() {
                            selectedIndex = 1;
                          });
                        }
                      },
                    ),
                  );
                },
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      decoration: const BoxDecoration(
        color: Color(0xFF1E3A8A),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Kuota Lokal di:',
                      style: TextStyle(color: Colors.white70)),
                  Text('Kab. Pidie',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold)),
                ],
              ),
              InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const WalletScreen()),
                  ).then((_) => setState(() {}));
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.account_balance_wallet,
                          color: Colors.amber, size: 20),
                      SizedBox(width: 8),
                      Text('Dompet Pulsa',
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold)),
                      SizedBox(width: 4),
                      Icon(Icons.settings, color: Colors.white70, size: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.12),
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Row(
              children: [
                Icon(Icons.bolt, color: Color(0xFFF59E0B), size: 34),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                      'Promo paket internet, pulsa, telepon, dan SMS tersedia hari ini.',
                      style: TextStyle(color: Colors.white, fontSize: 15)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildSearchBox() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: const Row(
          children: [
            Icon(Icons.tune, color: Color(0xFFF59E0B), size: 32),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Cari paket yang kaya gimana?',
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('Filter masa aktif, banyak kuota, jenis paket',
                      style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Color(0xFF0F172A), size: 34),
          ],
        ),
      ),
    );
  }

  Widget buildCategories() {
    final categories = [
      {'title': 'Internet', 'icon': Icons.language},
      {'title': 'Pulsa', 'icon': Icons.phone_android},
    ];

    return SizedBox(
      height: 116,
      child: GridView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1,
          mainAxisSpacing: 14,
          crossAxisSpacing: 0,
          childAspectRatio: 1.10,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final title = categories[index]['title'] as String;

          return CategoryItem(
            title: title,
            icon: categories[index]['icon'] as IconData,
            onTap: () {
              if (title == 'Internet') {
                Navigator.push<Transaksi>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const InternetScreen(),
                  ),
                ).then((transaksi) {
                  if (transaksi != null && mounted) {
                    setState(() {
                      selectedIndex = 1;
                    });
                  }
                });
              } else if (title == 'Pulsa') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PulsaScreen(),
                  ),
                ).then((_) => setState(() {}));
              }
            },
          );
        },
      ),
    );
  }
}
