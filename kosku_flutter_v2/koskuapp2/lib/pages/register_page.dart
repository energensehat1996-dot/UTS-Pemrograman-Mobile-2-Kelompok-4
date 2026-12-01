import 'package:flutter/material.dart';

import '../constants.dart';
import '../services/auth_service.dart';
import '../utils/validator.dart';
import 'main_shell.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaC = TextEditingController();
  final _emailC = TextEditingController();
  final _hpC = TextEditingController();
  final _sandiC = TextEditingController();
  final _ulangC = TextEditingController();
  bool _sembunyi = true;
  bool _loading = false;

  @override
  void dispose() {
    _namaC.dispose();
    _emailC.dispose();
    _hpC.dispose();
    _sandiC.dispose();
    _ulangC.dispose();
    super.dispose();
  }

  Future<void> _daftar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    final error = await AuthService.daftar(
      nama: _namaC.text,
      email: _emailC.text,
      hp: _hpC.text,
      sandi: _sandiC.text,
    );
    if (!mounted) return;
    setState(() => _loading = false);
    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    // Akun dibuat dan langsung masuk. Tumpukan halaman login dibuang.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const MainShell()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Akun',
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
              const Text('Buat akun KosKu',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              const Text('Isi data berikut untuk mulai mencari kos.',
                  style: TextStyle(fontSize: 14, color: kTeksRedup)),
              const SizedBox(height: 20),
              TextFormField(
                controller: _namaC,
                textCapitalization: TextCapitalization.words,
                decoration: inputDekor('Nama lengkap'),
                validator: validasiNama,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _emailC,
                keyboardType: TextInputType.emailAddress,
                decoration: inputDekor('Email', hint: 'nama@email.com'),
                validator: validasiEmail,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _hpC,
                keyboardType: TextInputType.phone,
                decoration: inputDekor('Nomor WhatsApp', hint: '08xxxxxxxxxx'),
                validator: validasiHp,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _sandiC,
                obscureText: _sembunyi,
                decoration: inputDekor(
                  'Kata sandi',
                  suffix: IconButton(
                    tooltip: 'Tampilkan atau sembunyikan kata sandi',
                    icon: Icon(_sembunyi
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined),
                    onPressed: () => setState(() => _sembunyi = !_sembunyi),
                  ),
                ),
                validator: validasiSandi,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _ulangC,
                obscureText: _sembunyi,
                decoration: inputDekor('Ulangi kata sandi'),
                validator: (v) =>
                    v != _sandiC.text ? 'Kata sandi tidak sama' : null,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _loading ? null : _daftar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: _loading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                              strokeWidth: 2.5, color: Colors.white),
                        )
                      : const Text('Daftar',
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
