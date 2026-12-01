import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/kos.dart';
import '../models/pesanan.dart';

/// Data milik pengguna yang sedang login: pesanan, favorit, metode bayar.
/// Disimpan per akun di penyimpanan lokal perangkat (shared_preferences).
class DataService {
  DataService._();

  static const List<String> daftarMetode = [
    'Transfer Bank BCA',
    'Transfer Bank BRI',
    'Transfer Bank Mandiri',
    'GoPay',
    'OVO',
    'DANA',
  ];

  static late SharedPreferences _prefs;
  static String? _email;

  static final ValueNotifier<List<Pesanan>> pesanan =
      ValueNotifier<List<Pesanan>>([]);
  static final ValueNotifier<Set<String>> favorit =
      ValueNotifier<Set<String>>({});
  static final ValueNotifier<String> metode =
      ValueNotifier<String>(daftarMetode.first);

  static void init(SharedPreferences prefs) => _prefs = prefs;

  static String _k(String nama) => '${nama}_$_email';

  /// Dipanggil setelah login: memuat data milik akun tersebut.
  static void muat(String email) {
    _email = email;
    final rawPesanan = _prefs.getString(_k('pesanan'));
    if (rawPesanan == null) {
      pesanan.value = [];
    } else {
      final list = jsonDecode(rawPesanan) as List<dynamic>;
      pesanan.value = list
          .map((e) => Pesanan.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    favorit.value = (_prefs.getStringList(_k('favorit')) ?? []).toSet();
    final m = _prefs.getString(_k('metode'));
    metode.value = (m != null && daftarMetode.contains(m)) ? m : daftarMetode.first;
  }

  /// Dipanggil saat keluar: data di memori dikosongkan.
  static void kosongkan() {
    _email = null;
    pesanan.value = [];
    favorit.value = {};
    metode.value = daftarMetode.first;
  }

  static Future<void> _simpanPesanan() => _prefs.setString(
      _k('pesanan'), jsonEncode(pesanan.value.map((p) => p.toJson()).toList()));

  /// Membuat pesanan baru dengan status "Menunggu pembayaran".
  static Future<Pesanan> tambahPesanan({
    required Kos kos,
    required String tanggal,
    required int durasi,
    required int total,
  }) async {
    final nomor = (_prefs.getInt(_k('no_pesanan')) ?? 0) + 1;
    await _prefs.setInt(_k('no_pesanan'), nomor);
    final p = Pesanan(
      kode: '#KK-${nomor.toString().padLeft(4, '0')}',
      kosId: kos.id,
      namaKos: kos.nama,
      ringkasan: 'Masuk $tanggal · $durasi bulan',
      status: Pesanan.menunggu,
      total: total,
    );
    pesanan.value = [p, ...pesanan.value]; // terbaru di atas
    await _simpanPesanan();
    return p;
  }

  static Future<void> ubahStatus(String kode, String statusBaru) async {
    pesanan.value = pesanan.value
        .map((p) => p.kode == kode ? p.copyWith(status: statusBaru) : p)
        .toList();
    await _simpanPesanan();
  }

  static bool isFavorit(String kosId) => favorit.value.contains(kosId);

  static Future<void> toggleFavorit(String kosId) async {
    final baru = {...favorit.value};
    if (!baru.remove(kosId)) baru.add(kosId);
    favorit.value = baru;
    await _prefs.setStringList(_k('favorit'), baru.toList());
  }

  static Future<void> setMetode(String nama) async {
    metode.value = nama;
    await _prefs.setString(_k('metode'), nama);
  }
}
