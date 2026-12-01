/// Fungsi validasi yang dipakai bersama oleh semua form.
String? validasiNama(String? v) =>
    (v == null || v.trim().isEmpty) ? 'Nama wajib diisi' : null;

String? validasiEmail(String? v) {
  if (v == null || v.trim().isEmpty) return 'Email wajib diisi';
  final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
  return ok ? null : 'Format email tidak valid';
}

String? validasiSandi(String? v) {
  if (v == null || v.isEmpty) return 'Kata sandi wajib diisi';
  if (v.length < 6) return 'Minimal 6 karakter';
  return null;
}

/// Nomor HP Indonesia: diawali 08, total 10 sampai 13 digit.
String? validasiHp(String? v) {
  if (v == null || v.trim().isEmpty) return 'Nomor WhatsApp wajib diisi';
  final angka = bersihkanHp(v);
  if (!RegExp(r'^08\d{8,11}$').hasMatch(angka)) {
    return 'Nomor harus diawali 08 dan 10-13 digit';
  }
  return null;
}

String bersihkanHp(String v) => v.replaceAll(RegExp(r'[\s\-]'), '');
