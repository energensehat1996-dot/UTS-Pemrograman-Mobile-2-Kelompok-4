import 'package:flutter/material.dart';

// Warna yang dipakai di seluruh aplikasi.
const Color kPrimary = Color(0xFF0E7C7B);
const Color kPrimaryDark = Color(0xFF0B5C5B);
const Color kHarga = Color(0xFFB4501A);
const Color kTeksUtama = Color(0xFF0B2E33);
const Color kTeksRedup = Color(0xFF4A5B5F);
const Color kGaris = Color(0xFFAFC3C3);
const Color kLatar = Color(0xFFF3F7F6);
const Color kChipLatar = Color(0xFFE3F1F0);
const Color kHijauWa = Color(0xFF0F7A40);

/// Dekorasi standar untuk semua kolom isian (TextField).
InputDecoration inputDekor(String label, {String? hint, Widget? suffix}) {
  return InputDecoration(
    labelText: label,
    hintText: hint,
    suffixIcon: suffix,
    filled: true,
    fillColor: Colors.white,
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: kGaris),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: kGaris),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: kPrimary, width: 2),
    ),
  );
}
