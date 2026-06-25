import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../data/dompet_data.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  late final TextEditingController namaQrisController;
  late final TextEditingController kodeMerchantController;
  late final TextEditingController catatanQrisController;

  late bool pulsaAktif;
  late bool qrisAktif;
  late bool danaAktif;
  late String warnaQris;
  Uint8List? gambarQrisBytes;

  @override
  void initState() {
    super.initState();
    namaQrisController = TextEditingController(text: DompetData.namaQris);
    kodeMerchantController = TextEditingController(
      text: DompetData.kodeMerchant,
    );
    catatanQrisController = TextEditingController(text: DompetData.catatanQris);
    pulsaAktif = DompetData.pulsaAktif;
    qrisAktif = DompetData.qrisAktif;
    danaAktif = DompetData.danaAktif;
    warnaQris = DompetData.warnaQris;
    gambarQrisBytes = DompetData.gambarQrisBytes;
  }

  @override
  void dispose() {
    namaQrisController.dispose();
    kodeMerchantController.dispose();
    catatanQrisController.dispose();
    super.dispose();
  }

  Future<void> pilihGambarQris() async {
    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);

    if (file == null) return;

    final bytes = await file.readAsBytes();
    setState(() {
      gambarQrisBytes = bytes;
    });
  }

  void hapusGambarQris() {
    setState(() {
      gambarQrisBytes = null;
      DompetData.gambarQrisBytes = null;
    });
  }

  void simpanPengaturan() {
    if (!pulsaAktif && !qrisAktif && !danaAktif) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Minimal satu metode pembayaran harus aktif'),
        ),
      );
      return;
    }

    DompetData.namaQris = namaQrisController.text.trim().isEmpty
        ? 'QRIS Toko Pulsa'
        : namaQrisController.text.trim();
    DompetData.kodeMerchant = kodeMerchantController.text.trim().isEmpty
        ? 'NMID1234567890'
        : kodeMerchantController.text.trim();
    DompetData.catatanQris = catatanQrisController.text.trim().isEmpty
        ? 'Scan QRIS ini untuk pembayaran paket.'
        : catatanQrisController.text.trim();
    DompetData.pulsaAktif = pulsaAktif;
    DompetData.qrisAktif = qrisAktif;
    DompetData.danaAktif = danaAktif;
    DompetData.warnaQris = warnaQris;
    DompetData.gambarQrisBytes = gambarQrisBytes;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pengaturan Dompet Pulsa berhasil disimpan'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text('Dompet Pulsa'),
        backgroundColor: const Color(0xFF1E3A8A),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                buildSaldoCard(),
                const SizedBox(height: 22),
                const Text(
                  'Kontrol Metode Pembayaran',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 12),
                buildPaymentControlCard(),
                const SizedBox(height: 22),
                const Text(
                  'Edit QRIS',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 12),
                buildQrisEditCard(),
                const SizedBox(height: 22),
                const Text(
                  'Preview QRIS',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 12),
                buildQrisPreview(),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton.icon(
                    onPressed: simpanPengaturan,
                    icon: const Icon(Icons.save),
                    label: const Text(
                      'SIMPAN PENGATURAN',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFF59E0B),
                      foregroundColor: const Color(0xFF0F172A),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildSaldoCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1E3A8A), Color(0xFF2563EB)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.account_balance_wallet, color: Colors.amber, size: 32),
              SizedBox(width: 12),
              Text(
                'Dompet Pulsa',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          SizedBox(height: 18),
          Text('Saldo Demo', style: TextStyle(color: Colors.white70)),
          SizedBox(height: 4),
          Text(
            'Rp250.000',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Menu ini dipakai untuk mengatur metode pembayaran dan gambar QRIS.',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  Widget buildPaymentControlCard() {
    return Container(
      decoration: cardDecoration(),
      child: Column(
        children: [
          buildSwitchTile(
            title: 'Pulsa',
            subtitle:
                'Munculkan atau sembunyikan pembayaran memakai saldo pulsa.',
            icon: Icons.phone_android,
            value: pulsaAktif,
            onChanged: (value) => setState(() => pulsaAktif = value),
          ),
          const Divider(height: 1),
          buildSwitchTile(
            title: 'QRIS',
            subtitle:
                'Munculkan atau sembunyikan pembayaran QRIS di semua transaksi.',
            icon: Icons.qr_code_2,
            value: qrisAktif,
            onChanged: (value) => setState(() => qrisAktif = value),
          ),
          const Divider(height: 1),
          buildSwitchTile(
            title: 'DANA',
            subtitle: 'Munculkan atau sembunyikan pembayaran e-wallet DANA.',
            icon: Icons.account_balance_wallet,
            value: danaAktif,
            onChanged: (value) => setState(() => danaAktif = value),
          ),
        ],
      ),
    );
  }

  Widget buildSwitchTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      activeColor: const Color(0xFF1E3A8A),
      secondary: Icon(icon, color: const Color(0xFF1E3A8A)),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w900,
          color: Color(0xFF0F172A),
        ),
      ),
      subtitle: Text(subtitle),
    );
  }

  Widget buildQrisEditCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: cardDecoration(),
      child: Column(
        children: [
          TextField(
            controller: namaQrisController,
            decoration: inputDecoration('Nama QRIS / Logo', Icons.storefront),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: kodeMerchantController,
            decoration: inputDecoration(
              'Kode Merchant QRIS',
              Icons.confirmation_number,
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: catatanQrisController,
            maxLines: 2,
            decoration: inputDecoration('Catatan Pembayaran QRIS', Icons.notes),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            value: warnaQris,
            decoration: inputDecoration('Warna Logo QRIS', Icons.palette),
            items: const [
              DropdownMenuItem(value: 'Hitam', child: Text('Hitam')),
              DropdownMenuItem(value: 'Ungu', child: Text('Ungu')),
              DropdownMenuItem(value: 'Pink', child: Text('Pink')),
              DropdownMenuItem(value: 'Biru', child: Text('Biru')),
            ],
            onChanged: (value) => setState(() => warnaQris = value ?? 'Hitam'),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton.icon(
              onPressed: pilihGambarQris,
              icon: const Icon(Icons.image),
              label: const Text('AMBIL GAMBAR QRIS DARI GALERI / PC'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF1E3A8A),
                side: const BorderSide(color: Color(0xFF1E3A8A), width: 1.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
          if (gambarQrisBytes != null) ...[
            const SizedBox(height: 10),
            TextButton.icon(
              onPressed: hapusGambarQris,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus gambar QRIS'),
            ),
          ],
        ],
      ),
    );
  }

  InputDecoration inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: const Color(0xFFF8FAFC),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFF1E3A8A), width: 2),
      ),
    );
  }

  Widget buildQrisPreview() {
    final previewColor = getPreviewColor();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: cardDecoration(),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.qr_code_2, color: previewColor, size: 32),
              const SizedBox(width: 8),
              Text(
                'QRIS',
                style: TextStyle(
                  color: previewColor,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            namaQrisController.text.trim().isEmpty
                ? 'QRIS Toko Pulsa'
                : namaQrisController.text.trim(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF0F172A),
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 16),
          buildQrisImageBox(previewColor),
          const SizedBox(height: 12),
          Text(
            kodeMerchantController.text.trim().isEmpty
                ? 'NMID1234567890'
                : kodeMerchantController.text.trim(),
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 6),
          Text(
            catatanQrisController.text.trim().isEmpty
                ? 'Scan QRIS ini untuk pembayaran paket.'
                : catatanQrisController.text.trim(),
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget buildQrisImageBox(Color previewColor) {
    return Container(
      width: 190,
      height: 190,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: previewColor, width: 2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: gambarQrisBytes != null
          ? ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.memory(gambarQrisBytes!, fit: BoxFit.cover),
            )
          : GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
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
                  color: hitam ? previewColor : Colors.white,
                );
              },
            ),
    );
  }

  Color getPreviewColor() {
    switch (warnaQris) {
      case 'Ungu':
        return const Color(0xFF1E3A8A);
      case 'Pink':
        return const Color(0xFF2563EB);
      case 'Biru':
        return const Color(0xFF0998E6);
      default:
        return Colors.black;
    }
  }

  BoxDecoration cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.08),
          blurRadius: 12,
          offset: const Offset(0, 5),
        ),
      ],
    );
  }
}
