import 'package:flutter/material.dart';

import '../constants.dart';
import '../data/dummy_kos.dart';
import '../models/kos.dart';
import '../services/auth_service.dart';
import '../widgets/kos_card.dart';
import 'detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  static const List<String> _opsiFilter = ['Semua', 'Putri', 'Putra', 'Campur'];

  final _cariC = TextEditingController();
  String _filter = 'Semua';
  String _kata = '';

  @override
  void dispose() {
    _cariC.dispose();
    super.dispose();
  }

  List<Kos> get _hasil {
    final q = _kata.toLowerCase();
    return daftarKos.where((k) {
      final cocokTipe = _filter == 'Semua' || k.tipe == _filter;
      final cocokKata = q.isEmpty ||
          k.nama.toLowerCase().contains(q) ||
          k.alamat.toLowerCase().contains(q);
      return cocokTipe && cocokKata;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final hasil = _hasil;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ValueListenableBuilder(
              valueListenable: AuthService.aktif,
              builder: (context, akun, _) {
                final depan = (akun?.nama ?? '').trim().split(' ').first;
                return Text(depan.isEmpty ? 'Halo' : 'Halo, $depan',
                    style: const TextStyle(fontSize: 14, color: kTeksRedup));
              },
            ),
            const SizedBox(height: 4),
            const Text(
              'Mau cari kos di mana?',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _cariC,
              onChanged: (v) => setState(() => _kata = v),
              decoration: inputDekor('Cari nama kos atau lokasi').copyWith(
                prefixIcon: const Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 12),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _opsiFilter.map((opsi) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(opsi),
                      selected: _filter == opsi,
                      onSelected: (_) => setState(() => _filter = opsi),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),
            const Text('Kos terdekat',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Expanded(
              child: hasil.isEmpty
                  ? const Center(child: Text('Kos tidak ditemukan'))
                  : ListView.builder(
                      itemCount: hasil.length,
                      itemBuilder: (context, i) {
                        final kos = hasil[i];
                        return KosCard(
                          kos: kos,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DetailPage(kos: kos),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
