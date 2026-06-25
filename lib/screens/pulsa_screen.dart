import 'package:flutter/material.dart';
import '../data/transaksi_data.dart';
import '../models/transaksi.dart';

class PulsaScreen extends StatefulWidget {
  const PulsaScreen({super.key});

  @override
  State<PulsaScreen> createState() => _PulsaScreenState();
}

class _PulsaScreenState extends State<PulsaScreen> {
  final TextEditingController nomorController = TextEditingController();
  int? nominalTerpilih;

  final List<int> nominalList = [
    25000,
    50000,
    100000,
    200000,
    300000,
    500000,
    1000000,
  ];

  String formatNominal(int angka) {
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

    return hasil;
  }

  String formatRupiah(int angka) {
    return 'Rp${formatNominal(angka)}';
  }

  @override
  void dispose() {
    nomorController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool tombolAktif =
        nomorController.text.isNotEmpty && nominalTerpilih != null;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Color(0xFF0F172A),
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Expanded(
                    child: Text(
                      'ISI PULSA',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF1E3A8A),
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const SizedBox(width: 48),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 32),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Pulsa Tersedia',
                    style: TextStyle(color: Color(0xFF64748B), fontSize: 18),
                  ),
                  Text(
                    'Rp0',
                    style: TextStyle(
                      color: Color(0xFF0F172A),
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              height: 14,
              color: const Color(0xFFF1F5F9),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 24, 32, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'NOMOR HANDPHONE',
                    style: TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 17,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 14),
                  TextField(
                    controller: nomorController,
                    keyboardType: TextInputType.phone,
                    onChanged: (_) {
                      setState(() {});
                    },
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 18,
                      ),
                      suffixIcon: const Icon(
                        Icons.history,
                        color: Color(0xFF2563EB),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: const BorderSide(color: Color(0xFFCBD5E1)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(6),
                        borderSide: const BorderSide(
                          color: Color(0xFF1E3A8A),
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        'AMBIL DARI KONTAK',
                        style: TextStyle(
                          color: Color(0xFF2563EB),
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              height: 14,
              color: const Color(0xFFF1F5F9),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(32, 30, 32, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'PILIH NOMINAL',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontSize: 18,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 28),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: nominalList.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 18,
                            crossAxisSpacing: 18,
                            childAspectRatio: 1.45,
                          ),
                      itemBuilder: (context, index) {
                        final nominal = nominalList[index];
                        final aktif = nominalTerpilih == nominal;

                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              nominalTerpilih = nominal;
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: aktif
                                    ? const Color(0xFF1E3A8A)
                                    : const Color(0xFFE2E8F0),
                                width: aktif ? 2 : 1.2,
                              ),
                            ),
                            child: Center(
                              child: Text(
                                formatNominal(nominal),
                                style: TextStyle(
                                  color: aktif
                                      ? const Color(0xFF1E3A8A)
                                      : const Color(0xFF0F172A),
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 120),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 10, 32, 24),
              child: SizedBox(
                width: double.infinity,
                height: 64,
                child: ElevatedButton(
                  onPressed: tombolAktif
                      ? () {
                          final transaksi = Transaksi(
                            namaPaket:
                                'Isi Pulsa ${formatRupiah(nominalTerpilih!)}',
                            nomorHp: nomorController.text.trim(),
                            harga: nominalTerpilih!,
                            tanggal: DateTime.now(),
                            metodePembayaran: 'Pulsa',
                          );

                          TransaksiData.tambah(transaksi);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Pulsa ${formatRupiah(nominalTerpilih!)} berhasil dibeli untuk nomor ${nomorController.text}',
                              ),
                            ),
                          );

                          setState(() {
                            nominalTerpilih = null;
                            nomorController.clear();
                          });
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1E3A8A),
                    disabledBackgroundColor: const Color(0xFFA5A5A5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(32),
                    ),
                  ),
                  child: const Text(
                    'LANJUT',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
