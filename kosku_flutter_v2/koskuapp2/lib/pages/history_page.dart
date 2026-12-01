import 'package:flutter/material.dart';

import '../constants.dart';
import '../models/kos.dart';
import '../models/pesanan.dart';
import '../services/data_service.dart';
import '../widgets/bayar_sheet.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: kLatar,
          title: const Text('Riwayat Pesanan',
              style: TextStyle(fontWeight: FontWeight.w800)),
          bottom: const TabBar(
            tabs: [Tab(text: 'Aktif'), Tab(text: 'Selesai')],
          ),
        ),
        body: ValueListenableBuilder<List<Pesanan>>(
          valueListenable: DataService.pesanan,
          builder: (context, semua, _) {
            final aktif = semua.where((p) => p.berjalan).toList();
            final selesai = semua.where((p) => !p.berjalan).toList();
            return TabBarView(
              children: [
                _DaftarPesanan(items: aktif),
                _DaftarPesanan(items: selesai),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _DaftarPesanan extends StatelessWidget {
  final List<Pesanan> items;

  const _DaftarPesanan({required this.items});

  // Mengembalikan [warna latar, warna teks] untuk chip status.
  List<Color> _warnaStatus(String status) {
    switch (status) {
      case Pesanan.menunggu:
        return const [Color(0xFFFFF1D6), Color(0xFF7A4A00)];
      case Pesanan.aktif:
        return const [Color(0xFFDDF3E4), Color(0xFF14532D)];
      case Pesanan.dibatalkan:
        return const [Color(0xFFFBE3E1), Color(0xFF8C1D18)];
      default:
        return const [Color(0xFFE6EAEA), Color(0xFF38494D)];
    }
  }

  Future<void> _konfirmasiUbah(BuildContext context, Pesanan p,
      {required String judul,
      required String isi,
      required String statusBaru}) async {
    final ya = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(judul),
        content: Text(isi),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Tidak')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Ya')),
        ],
      ),
    );
    if (ya == true) await DataService.ubahStatus(p.kode, statusBaru);
  }

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(child: Text('Belum ada pesanan'));
    }
    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: items.length,
      itemBuilder: (context, i) {
        final p = items[i];
        final warna = _warnaStatus(p.status);
        return Card(
          elevation: 0,
          color: Colors.white,
          margin: const EdgeInsets.only(bottom: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 3),
                      decoration: BoxDecoration(
                        color: warna[0],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(p.status,
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: warna[1])),
                    ),
                    Text(p.kode,
                        style: const TextStyle(
                            fontSize: 12, color: kTeksRedup)),
                  ],
                ),
                const SizedBox(height: 10),
                Text(p.namaKos,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(p.ringkasan,
                          style: const TextStyle(
                              fontSize: 13, color: kTeksRedup)),
                    ),
                    Text(formatRupiah(p.total),
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: kHarga)),
                  ],
                ),
                if (p.status == Pesanan.menunggu) ...[
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _konfirmasiUbah(context, p,
                              judul: 'Batalkan pesanan?',
                              isi: 'Pesanan ${p.kode} akan dibatalkan.',
                              statusBaru: Pesanan.dibatalkan),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: const Color(0xFFB3261E),
                            minimumSize: const Size(0, 44),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text('Batalkan'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () async {
                            final ok = await tampilkanPembayaran(context, p);
                            if (ok && context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        'Pembayaran berhasil (simulasi)')),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kPrimary,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(0, 44),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text('Bayar sekarang',
                              style: TextStyle(fontWeight: FontWeight.w700)),
                        ),
                      ),
                    ],
                  ),
                ],
                if (p.status == Pesanan.aktif) ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: OutlinedButton(
                      onPressed: () => _konfirmasiUbah(context, p,
                          judul: 'Akhiri sewa?',
                          isi: 'Pesanan ${p.kode} akan ditandai selesai.',
                          statusBaru: Pesanan.selesai),
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Akhiri sewa'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
