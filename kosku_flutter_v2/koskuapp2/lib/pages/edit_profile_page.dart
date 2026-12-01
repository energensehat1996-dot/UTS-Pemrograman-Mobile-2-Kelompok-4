import 'package:flutter/material.dart';

import '../constants.dart';
import '../services/auth_service.dart';
import '../utils/validator.dart';

/// Ubah nama, nomor HP, dan kata sandi.
class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formData = GlobalKey<FormState>();
  final _formSandi = GlobalKey<FormState>();
  late final TextEditingController _namaC =
      TextEditingController(text: AuthService.aktif.value?.nama ?? '');
  late final TextEditingController _hpC =
      TextEditingController(text: AuthService.aktif.value?.hp ?? '');
  final _lamaC = TextEditingController();
  final _baruC = TextEditingController();

  @override
  void dispose() {
    _namaC.dispose();
    _hpC.dispose();
    _lamaC.dispose();
    _baruC.dispose();
    super.dispose();
  }

  void _info(String pesan) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));

  Future<void> _simpanData() async {
    if (!_formData.currentState!.validate()) return;
    final error =
        await AuthService.ubahProfil(nama: _namaC.text, hp: _hpC.text);
    if (!mounted) return;
    _info(error ?? 'Data diri disimpan');
  }

  Future<void> _simpanSandi() async {
    if (!_formSandi.currentState!.validate()) return;
    final error = await AuthService.ubahSandi(_lamaC.text, _baruC.text);
    if (!mounted) return;
    if (error == null) {
      _lamaC.clear();
      _baruC.clear();
    }
    _info(error ?? 'Kata sandi diubah');
  }

  ButtonStyle get _gaya => ElevatedButton.styleFrom(
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 50),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Diri',
            style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: kLatar,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Form(
              key: _formData,
              child: Column(
                children: [
                  TextFormField(
                    controller: _namaC,
                    textCapitalization: TextCapitalization.words,
                    decoration: inputDekor('Nama lengkap'),
                    validator: validasiNama,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    initialValue: AuthService.aktif.value?.email ?? '',
                    enabled: false,
                    decoration: inputDekor('Email (tidak bisa diubah)'),
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _hpC,
                    keyboardType: TextInputType.phone,
                    decoration: inputDekor('Nomor WhatsApp'),
                    validator: validasiHp,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                      onPressed: _simpanData,
                      style: _gaya,
                      child: const Text('Simpan data diri')),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text('Ubah kata sandi',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            Form(
              key: _formSandi,
              child: Column(
                children: [
                  TextFormField(
                    controller: _lamaC,
                    obscureText: true,
                    decoration: inputDekor('Kata sandi lama'),
                    validator: (v) => (v == null || v.isEmpty)
                        ? 'Kata sandi lama wajib diisi'
                        : null,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _baruC,
                    obscureText: true,
                    decoration: inputDekor('Kata sandi baru'),
                    validator: validasiSandi,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                      onPressed: _simpanSandi,
                      style: _gaya,
                      child: const Text('Ubah kata sandi')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
