import 'package:flutter/material.dart';
import '../data/dompet_data.dart';
import '../data/transaksi_data.dart';
import '../models/paket.dart';
import '../models/transaksi.dart';

class ConfirmationScreen extends StatefulWidget {
  final Paket paket;
  final String nomorHp;
  final String metode;
  final IconData icon;
  final Color warna;

  const ConfirmationScreen({
    super.key,
    required this.paket,
    required this.nomorHp,
    required this.metode,
    required this.icon,
    required this.warna,
  });

  @override
  State<ConfirmationScreen> createState() => _ConfirmationScreenState();
}

class _ConfirmationScreenState extends State<ConfirmationScreen> {
  bool aktivasiOtomatis = false;
  late final TextEditingController nomorController;

  @override
  void initState() {
    super.initState();
    nomorController = TextEditingController(text: widget.nomorHp);
  }

  @override
  void dispose() {
    nomorController.dispose();
    super.dispose();
  }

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

  void konfirmasi() {
    if (nomorController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Nomor tujuan wajib diisi')));
      return;
    }

    final transaksi = Transaksi(
      namaPaket: widget.paket.nama,
      nomorHp: nomorController.text.trim(),
      harga: widget.paket.harga,
      tanggal: DateTime.now(),
      metodePembayaran: widget.metode,
    );

    TransaksiData.tambah(transaksi);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Transaksi Berhasil'),
        content: Text(
          'Paket ${widget.paket.nama} berhasil dibeli untuk nomor ${nomorController.text.trim()} menggunakan ${widget.metode}.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context, transaksi);
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 18, 24, 150),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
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
                          'KONFIRMASI',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF1E3A8A),
                            fontSize: 21,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      const SizedBox(width: 48),
                    ],
                  ),
                  const SizedBox(height: 28),
                  const Center(
                    child: Text(
                      'Konfirmasi transaksi kamu di bawah ini',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Color(0xFF0F172A), fontSize: 20),
                    ),
                  ),
                  const SizedBox(height: 34),
                  buildLabelValue(
                    'PAKET',
                    widget.paket.nama.replaceAll('BRONET 65GB', 'BRONET 24Jam'),
                  ),
                  const SizedBox(height: 24),
                  buildEditableNomorHp(),
                  const SizedBox(height: 34),
                  const Text(
                    'METODE AKTIVASI',
                    style: TextStyle(
                      color: Color(0xFF64748B),
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(widget.icon, color: widget.warna, size: 42),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Text(
                          widget.metode,
                          style: const TextStyle(
                            color: Color(0xFF0F172A),
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: Colors.grey,
                        size: 34,
                      ),
                    ],
                  ),
                  const SizedBox(height: 34),
                  const Text(
                    'PROMO',
                    style: TextStyle(
                      color: Color(0xFF64748B),
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 14),
                  buildVoucherCard(),
                  const SizedBox(height: 30),
                  if (widget.metode == 'QRIS') buildQrisBox(),
                  if (widget.metode != 'QRIS') buildAutoCard(),
                  const SizedBox(height: 20),
                  buildBonusBlueCard(),
                ],
              ),
            ),
            Positioned(left: 0, right: 0, bottom: 0, child: buildBottomBar()),
          ],
        ),
      ),
    );
  }

  Widget buildEditableNomorHp() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'NOMOR TUJUAN',
          style: TextStyle(
            color: Color(0xFF64748B),
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 10),
        TextField(
          controller: nomorController,
          keyboardType: TextInputType.phone,
          style: const TextStyle(
            color: Color(0xFF0F172A),
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
          decoration: InputDecoration(
            hintText: 'Masukkan nomor HP tujuan',
            prefixIcon: const Icon(
              Icons.phone_android,
              color: Color(0xFF1E3A8A),
            ),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 18,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFF1E3A8A), width: 2),
            ),
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Nomor HP bisa kamu ubah sebelum transaksi dikonfirmasi.',
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }

  Widget buildLabelValue(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF64748B),
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            color: Color(0xFF0F172A),
            fontSize: 24,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget buildVoucherCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: const Row(
        children: [
          Icon(Icons.local_offer, color: Color(0xFF1E3A8A), size: 38),
          SizedBox(width: 18),
          Expanded(
            child: Text(
              'Pilih atau masukkan kode voucher',
              style: TextStyle(
                color: Color(0xFF0F172A),
                fontSize: 17,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Icon(Icons.chevron_right, color: Colors.grey, size: 34),
        ],
      ),
    );
  }

  Widget buildAutoCard() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'AKTIVASI OTOMATIS',
          style: TextStyle(
            color: Color(0xFF64748B),
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: cardDecoration(),
          child: Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Aktivasi Otomatis',
                      style: TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Otomatis dilakukan saat masa aktif paket habis atau kuota tersisa 100MB.',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: aktivasiOtomatis,
                activeColor: const Color(0xFF1E3A8A),
                onChanged: (value) => setState(() => aktivasiOtomatis = value),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildQrisBox() {
    final qrisColor = DompetData.warnaQrisColor;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'PEMBAYARAN QRIS',
          style: TextStyle(
            color: Color(0xFF64748B),
            fontWeight: FontWeight.w900,
            letterSpacing: 1.2,
          ),
        ),
        const SizedBox(height: 14),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(22),
          decoration: cardDecoration(),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.qr_code_2, color: qrisColor, size: 30),
                  const SizedBox(width: 8),
                  Text(
                    'QRIS',
                    style: TextStyle(
                      color: qrisColor,
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                DompetData.namaQris,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                DompetData.catatanQris,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 18),
              Container(
                width: 190,
                height: 190,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(color: qrisColor, width: 2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DompetData.gambarQrisBytes != null
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.memory(
                          DompetData.gambarQrisBytes!,
                          fit: BoxFit.cover,
                        ),
                      )
                    : GridView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 9,
                            ),
                        itemCount: 81,
                        itemBuilder: (context, index) {
                          final hitam =
                              index % 2 == 0 ||
                              index % 7 == 0 ||
                              index == 10 ||
                              index == 16 ||
                              index == 64 ||
                              index == 70;
                          return Container(
                            margin: const EdgeInsets.all(1),
                            color: hitam ? qrisColor : Colors.white,
                          );
                        },
                      ),
              ),
              const SizedBox(height: 16),
              Text(
                formatRupiah(widget.paket.harga),
                style: const TextStyle(
                  color: Color(0xFF0F172A),
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                DompetData.kodeMerchant,
                style: const TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 4),
              Text(
                DompetData.gambarQrisBytes == null
                    ? 'Contoh QRIS untuk demo tugas UTS'
                    : 'Gambar QRIS dari galeri / PC',
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget buildBonusBlueCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFE0F4FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        children: [
          Icon(Icons.card_giftcard, color: Color(0xFF2563EB), size: 42),
          SizedBox(width: 16),
          Expanded(
            child: Text(
              'Ada bonus jika kamu aktifkan paket tertentu. Kamu mendapatkan AXIS Coin dari transaksi ini.',
              style: TextStyle(
                color: Color(0xFF0F172A),
                fontSize: 16,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBottomBar() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: const BoxDecoration(
            color: Color(0xFF1E3A8A),
            borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
          ),
          child: const Text(
            'Kamu mendapatkan AXIS Coin dari transaksi ini.',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
          ),
        ),
        Container(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: 12,
                offset: Offset(0, -4),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'TOTAL',
                      style: TextStyle(
                        color: Color(0xFF64748B),
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      formatRupiah(widget.paket.harga),
                      style: const TextStyle(
                        color: Color(0xFF0F172A),
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 180,
                height: 58,
                child: ElevatedButton(
                  onPressed: konfirmasi,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF59E0B),
                    foregroundColor: const Color(0xFF0F172A),
                    elevation: 6,
                    shadowColor: Colors.black26,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  child: const Text(
                    'KONFIRMASI',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.09),
          blurRadius: 12,
          offset: const Offset(0, 5),
        ),
      ],
    );
  }
}
