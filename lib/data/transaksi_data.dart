import 'package:flutter/foundation.dart';
import '../models/transaksi.dart';

class TransaksiData {
  static final ValueNotifier<List<Transaksi>> notifier =
      ValueNotifier<List<Transaksi>>(<Transaksi>[]);

  static List<Transaksi> get riwayat => notifier.value;

  static void tambah(Transaksi transaksi) {
    notifier.value = <Transaksi>[transaksi, ...notifier.value];
  }

  static void hapusSemua() {
    notifier.value = <Transaksi>[];
  }
}
