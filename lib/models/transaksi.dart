class Transaksi {
  final String namaPaket;
  final String nomorHp;
  final int harga;
  final DateTime tanggal;
  final String metodePembayaran;

  const Transaksi({
    required this.namaPaket,
    required this.nomorHp,
    required this.harga,
    required this.tanggal,
    this.metodePembayaran = 'Pulsa',
  });
}
