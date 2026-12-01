import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/akun.dart';
import '../utils/validator.dart';
import 'data_service.dart';

/// Pendaftaran, login, dan sesi pengguna. Akun disimpan di perangkat.
/// Fungsi yang mengembalikan String? memberi pesan error, atau null bila berhasil.
class AuthService {
  AuthService._();

  static const _kAkun = 'akun_list';
  static const _kSesi = 'sesi_email';

  static late SharedPreferences _prefs;
  static final ValueNotifier<Akun?> aktif = ValueNotifier<Akun?>(null);

  /// Dipanggil sekali di main(): memulihkan sesi login terakhir.
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    DataService.init(_prefs);
    final email = _prefs.getString(_kSesi);
    if (email == null) return;
    final cocok = _semua().where((a) => a.email == email);
    if (cocok.isNotEmpty) {
      aktif.value = cocok.first;
      DataService.muat(email);
    }
  }

  static String _hash(String email, String sandi) =>
      sha256.convert(utf8.encode('$email|$sandi')).toString();

  static String _normal(String email) => email.trim().toLowerCase();

  static List<Akun> _semua() {
    final raw = _prefs.getString(_kAkun);
    if (raw == null) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list.map((e) => Akun.fromJson(e as Map<String, dynamic>)).toList();
  }

  static Future<void> _simpan(List<Akun> semua) => _prefs.setString(
      _kAkun, jsonEncode(semua.map((a) => a.toJson()).toList()));

  static Future<void> _mulaiSesi(Akun a) async {
    await _prefs.setString(_kSesi, a.email);
    aktif.value = a;
    DataService.muat(a.email);
  }

  static Future<String?> daftar({
    required String nama,
    required String email,
    required String hp,
    required String sandi,
  }) async {
    final e = _normal(email);
    final semua = _semua();
    if (semua.any((a) => a.email == e)) {
      return 'Email sudah terdaftar, silakan masuk';
    }
    final akun = Akun(
      nama: nama.trim(),
      email: e,
      hp: bersihkanHp(hp),
      sandiHash: _hash(e, sandi),
    );
    await _simpan([...semua, akun]);
    await _mulaiSesi(akun);
    return null;
  }

  static Future<String?> masuk(String email, String sandi) async {
    final e = _normal(email);
    final cocok = _semua().where((a) => a.email == e);
    if (cocok.isEmpty) return 'Email belum terdaftar. Silakan daftar dulu';
    final akun = cocok.first;
    if (akun.sandiHash != _hash(e, sandi)) return 'Kata sandi salah';
    await _mulaiSesi(akun);
    return null;
  }

  static Future<void> keluar() async {
    await _prefs.remove(_kSesi);
    aktif.value = null;
    DataService.kosongkan();
  }

  static Future<void> _perbarui(Akun baru) async {
    final semua = _semua().map((a) => a.email == baru.email ? baru : a).toList();
    await _simpan(semua);
    if (aktif.value?.email == baru.email) aktif.value = baru;
  }

  static Future<String?> ubahProfil({
    required String nama,
    required String hp,
  }) async {
    final a = aktif.value;
    if (a == null) return 'Sesi berakhir, silakan masuk lagi';
    await _perbarui(a.copyWith(nama: nama.trim(), hp: bersihkanHp(hp)));
    return null;
  }

  static Future<String?> ubahSandi(String lama, String baru) async {
    final a = aktif.value;
    if (a == null) return 'Sesi berakhir, silakan masuk lagi';
    if (a.sandiHash != _hash(a.email, lama)) return 'Kata sandi lama salah';
    await _perbarui(a.copyWith(sandiHash: _hash(a.email, baru)));
    return null;
  }

  /// Lupa kata sandi: verifikasi dengan email + nomor HP yang didaftarkan.
  static Future<String?> resetSandi({
    required String email,
    required String hp,
    required String sandiBaru,
  }) async {
    final e = _normal(email);
    final cocok = _semua().where((a) => a.email == e);
    if (cocok.isEmpty) return 'Email belum terdaftar';
    final akun = cocok.first;
    if (akun.hp != bersihkanHp(hp)) return 'Nomor HP tidak sesuai dengan akun';
    await _perbarui(akun.copyWith(sandiHash: _hash(e, sandiBaru)));
    return null;
  }
}
