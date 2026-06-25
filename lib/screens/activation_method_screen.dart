import 'package:flutter/material.dart';
import '../data/dompet_data.dart';
import '../models/paket.dart';
import '../models/transaksi.dart';
import 'confirmation_screen.dart';

class ActivationMethodScreen extends StatelessWidget {
  final Paket paket;
  final String nomorHp;

  const ActivationMethodScreen({
    super.key,
    required this.paket,
    required this.nomorHp,
  });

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

  Future<void> pilihMetode(
    BuildContext context,
    String metode,
    IconData icon,
    Color warna,
  ) async {
    final transaksi = await Navigator.push<Transaksi>(
      context,
      MaterialPageRoute(
        builder: (_) => ConfirmationScreen(
          paket: paket,
          nomorHp: nomorHp,
          metode: metode,
          icon: icon,
          warna: warna,
        ),
      ),
    );
    if (transaksi != null && context.mounted) {
      Navigator.pop(context, transaksi);
    }
  }

  @override
  Widget build(BuildContext context) {
    final adaMetode =
        DompetData.pulsaAktif || DompetData.qrisAktif || DompetData.danaAktif;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Color(0xFF0F172A),
                    ),
                  ),
                  const Expanded(
                    child: Text(
                      'METODE AKTIVASI',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF1E3A8A),
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'TOTAL',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      formatRupiah(paket.harga),
                      style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 28),
                    const Divider(),
                    const SizedBox(height: 24),
                    const Text(
                      'REKOMENDASI',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Metode pembayaran di halaman ini mengikuti pengaturan yang kamu aktifkan di menu Dompet Pulsa.',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 17,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (!adaMetode) buildNoMethodCard(),
                    if (DompetData.pulsaAktif) ...[
                      buildPulsaCard(context),
                      const SizedBox(height: 30),
                    ],
                    if (DompetData.qrisAktif) ...[
                      const Text(
                        'QRIS',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 14),
                      buildMethodCard(
                        context: context,
                        title: 'QRIS',
                        subtitle: DompetData.namaQris,
                        icon: Icons.qr_code_2,
                        color: DompetData.warnaQrisColor,
                        onTap: () => pilihMetode(
                          context,
                          'QRIS',
                          Icons.qr_code_2,
                          DompetData.warnaQrisColor,
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                    if (DompetData.danaAktif) ...[
                      const Text(
                        'E-WALLET',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                      const SizedBox(height: 14),
                      buildDanaCard(context),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildNoMethodCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: cardDecoration(),
      child: const Column(
        children: [
          Icon(Icons.payment, color: Color(0xFF1E3A8A), size: 48),
          SizedBox(height: 12),
          Text(
            'Belum ada metode pembayaran aktif',
            style: TextStyle(
              color: Color(0xFF0F172A),
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Silakan aktifkan Pulsa, QRIS, atau DANA dari menu Dompet Pulsa.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget buildPulsaCard(BuildContext context) {
    return Container(
      decoration: cardDecoration(),
      child: Column(
        children: [
          InkWell(
            onTap: () => pilihMetode(
              context,
              'Pulsa',
              Icons.phone_android,
              const Color(0xFF1E3A8A),
            ),
            child: const Padding(
              padding: EdgeInsets.all(18),
              child: Row(
                children: [
                  Icon(Icons.phone_android, color: Color(0xFF1E3A8A), size: 36),
                  SizedBox(width: 18),
                  Expanded(
                    child: Text(
                      'Pulsa',
                      style: TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Colors.grey, size: 34),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            color: const Color(0xFFF1F5F9),
            child: Row(
              children: [
                const Icon(Icons.info, color: Colors.deepOrange),
                const SizedBox(width: 14),
                const Expanded(
                  child: Text(
                    'Saldo Tidak Mencukupi',
                    style: TextStyle(
                      color: Colors.deepOrange,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Text(
                    'TOP UP',
                    style: TextStyle(
                      color: Color(0xFF0F172A),
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDanaCard(BuildContext context) {
    return Container(
      decoration: cardDecoration(),
      child: InkWell(
        onTap: () => pilihMetode(
          context,
          'DANA',
          Icons.account_balance_wallet,
          const Color(0xFF0998E6),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              const Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Color(0xFF0998E6),
                    child: Icon(
                      Icons.account_balance_wallet,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 18),
                  Expanded(
                    child: Text(
                      'DANA',
                      style: TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  Icon(Icons.chevron_right, color: Colors.grey, size: 34),
                ],
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.card_giftcard, color: Colors.orange),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'Cashback 20% Max Rp5Rb, min. Transaksi Rp25Rb. Persediaan terbatas.',
                        style: TextStyle(
                          color: Color(0xFF0F172A),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildMethodCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: cardDecoration(),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Row(
            children: [
              Icon(icon, color: color, size: 34),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 21,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: Colors.grey, size: 34),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.10),
          blurRadius: 12,
          offset: const Offset(0, 5),
        ),
      ],
    );
  }
}
