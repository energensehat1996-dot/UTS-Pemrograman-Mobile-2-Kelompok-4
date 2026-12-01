import 'package:flutter/material.dart';

import '../constants.dart';
import '../models/kos.dart';
import '../services/data_service.dart';
import '../utils/launcher.dart';
import 'booking_page.dart';

class DetailPage extends StatelessWidget {
  final Kos kos;

  const DetailPage({super.key, required this.kos});

  IconData _ikonFasilitas(String nama) {
    switch (nama) {
      case 'Wi-Fi':
        return Icons.wifi;
      case 'AC':
        return Icons.ac_unit;
      case 'KM dalam':
        return Icons.bathtub_outlined;
      case 'Kasur & lemari':
        return Icons.bed_outlined;
      default:
        return Icons.check_circle_outline;
    }
  }

  void _chatWa(BuildContext context) {
    bukaUrl(context, Uri.parse(kos.waLink));
  }

  /// Mengirim alamat + link Google Maps lewat WhatsApp
  /// supaya keluarga atau teman tahu ke mana kamu survei.
  void _bagikanLokasi(BuildContext context) {
    final peta = 'https://www.google.com/maps/search/?api=1&query='
        '${Uri.encodeComponent('${kos.nama} ${kos.alamat}')}';
    final pesan = 'Halo, saya akan survei ${kos.nama}.\n'
        'Alamat: ${kos.alamat}\n'
        'Peta: $peta';
    bukaUrl(context, Uri.https('wa.me', '/', {'text': pesan}));
  }

  @override
  Widget build(BuildContext context) {
    final atas = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Stack(
          children: [
            // Foto kos. Ganti dengan Image.asset(...) jika sudah punya foto.
            Container(
              height: 220,
              width: double.infinity,
              color: const Color(0xFFCFE6E4),
              child: const Icon(Icons.home_work_outlined,
                  size: 96, color: kPrimary),
            ),
            // Isi detail
            Padding(
              padding: const EdgeInsets.only(top: 192),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 2),
                          decoration: BoxDecoration(
                            color: kChipLatar,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(kos.tipe,
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: kPrimaryDark)),
                        ),
                        Text('★ ${kos.rating} · ${kos.jumlahUlasan} ulasan',
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(kos.nama,
                        style: const TextStyle(
                            fontSize: 24, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        const Icon(Icons.place_outlined,
                            size: 16, color: kTeksRedup),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text('${kos.alamat} · ${kos.jarak}',
                              style: const TextStyle(
                                  fontSize: 14, color: kTeksRedup)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text('Fasilitas',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 10),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 3.4,
                      children: kos.fasilitas.map((f) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: kLatar,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              Icon(_ikonFasilitas(f),
                                  size: 20, color: kPrimary),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(f,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500)),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),
                    const Text('Deskripsi',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Text(kos.deskripsi,
                        style: const TextStyle(
                            fontSize: 14, height: 1.5, color: kTeksRedup)),
                    const SizedBox(height: 20),
                    const Text('Kontak & Lokasi',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 10),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: kLatar,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${kos.namaPemilik} · Pemilik kos',
                              style: const TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 2),
                          Text('WhatsApp: ${kos.noWa}',
                              style: const TextStyle(
                                  fontSize: 14, color: kTeksRedup)),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () => _chatWa(context),
                                  icon: const Icon(Icons.chat_outlined,
                                      size: 18),
                                  label: const Text('Chat WhatsApp'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: kHijauWa,
                                    foregroundColor: Colors.white,
                                    minimumSize: const Size(0, 44),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: () => _bagikanLokasi(context),
                                  icon: const Icon(Icons.share_location,
                                      size: 18),
                                  label: const Text('Bagikan Lokasi'),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: kPrimaryDark,
                                    backgroundColor: Colors.white,
                                    side: const BorderSide(
                                        color: kPrimary, width: 1.5),
                                    minimumSize: const Size(0, 44),
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(12)),
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          const Text(
                            'Kirim lokasi kos ke keluarga atau teman sebelum survei.',
                            style: TextStyle(fontSize: 12, color: kTeksRedup),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Tombol favorit
            Positioned(
              top: atas + 8,
              right: 16,
              child: ValueListenableBuilder<Set<String>>(
                valueListenable: DataService.favorit,
                builder: (context, fav, _) {
                  final sudah = fav.contains(kos.id);
                  return CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      tooltip: sudah ? 'Hapus dari favorit' : 'Simpan ke favorit',
                      icon: Icon(
                        sudah ? Icons.favorite : Icons.favorite_border,
                        color: sudah ? const Color(0xFFB3261E) : kTeksUtama,
                      ),
                      onPressed: () => DataService.toggleFavorit(kos.id),
                    ),
                  );
                },
              ),
            ),
            // Tombol kembali
            Positioned(
              top: atas + 8,
              left: 16,
              child: CircleAvatar(
                radius: 22,
                backgroundColor: Colors.white,
                child: IconButton(
                  tooltip: 'Kembali',
                  icon: const Icon(Icons.arrow_back, color: kTeksUtama),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ],
        ),
      ),
      // Bar bawah: harga + tombol pesan
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Color(0xFFDCE6E6))),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Harga sewa',
                        style: TextStyle(fontSize: 12, color: kTeksRedup)),
                    Text.rich(
                      TextSpan(
                        text: formatRupiah(kos.harga),
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: kHarga),
                        children: const [
                          TextSpan(
                            text: ' /bulan',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: kTeksRedup),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 52,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => BookingPage(kos: kos)),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Pesan Sekarang',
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
