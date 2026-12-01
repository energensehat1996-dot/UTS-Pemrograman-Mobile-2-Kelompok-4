import 'package:flutter/material.dart';

import '../constants.dart';
import '../models/akun.dart';
import '../services/auth_service.dart';
import 'bantuan_page.dart';
import 'edit_profile_page.dart';
import 'favorit_page.dart';
import 'login_page.dart';
import 'metode_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget _menu(BuildContext context, IconData ikon, String judul, Widget tujuan) {
    return ListTile(
      leading: Icon(ikon, color: kPrimary),
      title: Text(judul,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
      trailing: const Icon(Icons.chevron_right, color: kTeksRedup),
      onTap: () => Navigator.push(
          context, MaterialPageRoute(builder: (_) => tujuan)),
    );
  }

  Future<void> _keluar(BuildContext context) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Keluar dari akun?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Batal')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Keluar')),
        ],
      ),
    );
    if (ya != true) return;
    await AuthService.keluar();
    if (!context.mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Profil',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800)),
            const SizedBox(height: 20),
            ValueListenableBuilder<Akun?>(
              valueListenable: AuthService.aktif,
              builder: (context, akun, _) {
                final nama = akun?.nama ?? '-';
                final inisial = nama.isEmpty ? '?' : nama[0].toUpperCase();
                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 36,
                        backgroundColor: kPrimary,
                        child: Text(inisial,
                            style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w800,
                                color: Colors.white)),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(nama,
                                style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700)),
                            const SizedBox(height: 2),
                            Text(akun?.email ?? '',
                                style: const TextStyle(
                                    fontSize: 14, color: kTeksRedup)),
                            const SizedBox(height: 2),
                            Text(akun?.hp ?? '',
                                style: const TextStyle(
                                    fontSize: 13, color: kTeksRedup)),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  _menu(context, Icons.person_outline, 'Data diri',
                      const EditProfilePage()),
                  const Divider(height: 1),
                  _menu(context, Icons.favorite_border, 'Kos favorit',
                      const FavoritPage()),
                  const Divider(height: 1),
                  _menu(context, Icons.credit_card, 'Metode pembayaran',
                      const MetodePage()),
                  const Divider(height: 1),
                  _menu(context, Icons.help_outline, 'Bantuan',
                      const BantuanPage()),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                onPressed: () => _keluar(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFB3261E),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: Color(0xFFE5B4B0)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Keluar',
                    style:
                        TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
