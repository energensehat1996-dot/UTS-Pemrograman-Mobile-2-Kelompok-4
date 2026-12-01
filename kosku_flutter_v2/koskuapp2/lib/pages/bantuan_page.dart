import 'package:flutter/material.dart';

import '../constants.dart';

class BantuanPage extends StatelessWidget {
  const BantuanPage({super.key});

  static const List<List<String>> _faq = [
    [
      'Bagaimana cara memesan kos?',
      'Pilih kos di Beranda, buka detailnya, tekan Pesan Sekarang, isi tanggal masuk, durasi, dan data penghuni, lalu lanjutkan ke pembayaran.'
    ],
    [
      'Berapa total yang harus dibayar?',
      'Total = harga sewa per bulan x durasi + deposit Rp 300.000.'
    ],
    [
      'Bagaimana menghubungi pemilik kos?',
      'Di halaman detail kos, tekan Chat WhatsApp untuk membuka percakapan dengan pemilik.'
    ],
    [
      'Untuk apa tombol Bagikan Lokasi?',
      'Mengirim nama, alamat, dan tautan peta kos ke keluarga atau teman sebelum survei agar lebih aman.'
    ],
    [
      'Bisakah saya membatalkan pesanan?',
      'Bisa, selama statusnya masih Menunggu pembayaran. Buka Riwayat lalu tekan Batalkan.'
    ],
    [
      'Apakah pembayaran sungguhan?',
      'Belum. Pembayaran pada versi ini hanya simulasi untuk keperluan tugas kuliah.'
    ],
    [
      'Lupa kata sandi?',
      'Di halaman masuk, tekan Lupa kata sandi lalu isi email dan nomor WhatsApp yang didaftarkan.'
    ],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bantuan',
            style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: kLatar,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: _faq
            .map((f) => Card(
                  elevation: 0,
                  color: Colors.white,
                  margin: const EdgeInsets.only(bottom: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: ExpansionTile(
                    shape: const Border(),
                    title: Text(f[0],
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600)),
                    childrenPadding:
                        const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    expandedAlignment: Alignment.centerLeft,
                    children: [
                      Text(f[1],
                          style: const TextStyle(
                              fontSize: 14, height: 1.5, color: kTeksRedup)),
                    ],
                  ),
                ))
            .toList(),
      ),
    );
  }
}
