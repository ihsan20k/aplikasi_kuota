import 'package:flutter/material.dart';
import '../data/transaksi_data.dart';
import '../models/transaksi.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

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

  String formatTanggal(DateTime tanggal) {
    final menit = tanggal.minute.toString().padLeft(2, '0');
    return '${tanggal.day}/${tanggal.month}/${tanggal.year} ${tanggal.hour}:$menit';
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
            decoration: const BoxDecoration(
              color: Color(0xFF1E3A8A),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Riwayat Transaksi',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: 'Hapus semua riwayat',
                  onPressed: () {
                    if (TransaksiData.riwayat.isEmpty) {
                      return;
                    }
                    TransaksiData.hapusSemua();
                  },
                  icon: const Icon(Icons.delete_sweep, color: Colors.white),
                ),
              ],
            ),
          ),
          Expanded(
            child: ValueListenableBuilder<List<Transaksi>>(
              valueListenable: TransaksiData.notifier,
              builder: (context, transaksiList, child) {
                if (transaksiList.isEmpty) {
                  return const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.receipt_long, size: 80, color: Colors.grey),
                        SizedBox(height: 12),
                        Text(
                          'Belum ada transaksi',
                          style: TextStyle(color: Colors.grey, fontSize: 16),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: transaksiList.length,
                  itemBuilder: (context, index) {
                    final item = transaksiList[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEFF6FF),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.check_circle,
                              color: Color(0xFF2563EB),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.namaPaket,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Nomor: ${item.nomorHp}',
                                  style: const TextStyle(color: Colors.grey),
                                ),
                                Text(
                                  'Metode: ${item.metodePembayaran}',
                                  style: const TextStyle(color: Colors.grey),
                                ),
                                Text(
                                  formatTanggal(item.tanggal),
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            formatRupiah(item.harga),
                            style: const TextStyle(
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF1E3A8A),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
