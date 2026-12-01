import 'package:flutter/material.dart';

import '../constants.dart';
import '../data/dummy_kos.dart';
import '../services/data_service.dart';
import '../widgets/kos_card.dart';
import 'detail_page.dart';

class FavoritPage extends StatelessWidget {
  const FavoritPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kos Favorit',
            style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: kLatar,
      ),
      body: ValueListenableBuilder<Set<String>>(
        valueListenable: DataService.favorit,
        builder: (context, fav, _) {
          final daftar = daftarKos.where((k) => fav.contains(k.id)).toList();
          if (daftar.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(32),
                child: Text(
                  'Belum ada kos favorit.\nKetuk ikon hati di halaman detail kos untuk menyimpan.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: kTeksRedup),
                ),
              ),
            );
          }
          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: daftar.length,
            itemBuilder: (context, i) {
              final kos = daftar[i];
              return KosCard(
                kos: kos,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailPage(kos: kos)),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
