import 'package:flutter/material.dart';

import '../constants.dart';
import '../services/auth_service.dart';
import '../utils/validator.dart';

/// Atur ulang kata sandi. Verifikasi memakai email dan nomor HP akun.
class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailC = TextEditingController();
  final _hpC = TextEditingController();
  final _sandiC = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _emailC.dispose();
    _hpC.dispose();
    _sandiC.dispose();
    super.dispose();
  }

  Future<void> _reset() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final error = await AuthService.resetSandi(
      email: _emailC.text,
      hp: _hpC.text,
      sandiBaru: _sandiC.text,
    );
    if (!mounted) return;
    setState(() => _loading = false);
    final pesan = error ?? 'Kata sandi diperbarui. Silakan masuk.';
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(pesan)));
    if (error == null) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lupa Kata Sandi',
            style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: kLatar,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Masukkan email dan nomor WhatsApp yang kamu daftarkan, '
                'lalu buat kata sandi baru.',
                style: TextStyle(fontSize: 14, color: kTeksRedup),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _emailC,
                keyboardType: TextInputType.emailAddress,
                decoration: inputDekor('Email'),
                validator: validasiEmail,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _hpC,
                keyboardType: TextInputType.phone,
                decoration: inputDekor('Nomor WhatsApp terdaftar'),
                validator: validasiHp,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _sandiC,
                obscureText: true,
                decoration: inputDekor('Kata sandi baru'),
                validator: validasiSandi,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _loading ? null : _reset,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Simpan kata sandi baru',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.w700)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
