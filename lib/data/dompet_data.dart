import 'dart:typed_data';

import 'package:flutter/material.dart';

class DompetData {
  static String namaQris = 'QRIS Toko Pulsa Risyad';
  static String kodeMerchant = 'NMID1234567890';
  static String catatanQris = 'Scan QRIS ini untuk pembayaran paket.';
  static Uint8List? gambarQrisBytes;

  static bool pulsaAktif = true;
  static bool qrisAktif = true;
  static bool danaAktif = true;

  static String warnaQris = 'Hitam';

  static Color get warnaQrisColor {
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
}
