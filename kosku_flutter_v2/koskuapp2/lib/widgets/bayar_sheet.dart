import 'package:flutter/material.dart';

import '../constants.dart';
import '../models/kos.dart';
import '../models/pesanan.dart';
import '../services/data_service.dart';

/// Lembar pembayaran. Ini SIMULASI: tidak ada uang yang diproses,
/// tombol konfirmasi hanya mengubah status pesanan menjadi Aktif.
/// Mengembalikan true bila pembayaran dikonfirmasi.
Future<bool> tampilkanPembayaran(BuildContext context, Pesanan p) async {
  final hasil = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    backgroundColor: Colors.white,
    builder: (ctx) => _BayarSheet(pesanan: p),
  );
  return hasil ?? false;
}

class _BayarSheet extends StatefulWidget {
  final Pesanan pesanan;
  const _BayarSheet({required this.pesanan});

  @override
  State<_BayarSheet> createState() => _BayarSheetState();
}

class _BayarSheetState extends State<_BayarSheet> {
  late String _metode = DataService.metode.value;
  bool _proses = false;

  Future<void> _konfirmasi() async {
    setState(() => _proses = true);
    await DataService.ubahStatus(widget.pesanan.kode, Pesanan.aktif);
    if (!mounted) return;
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.pesanan;
    return Padding(
      padding: EdgeInsets.fromLTRB(
          24, 0, 24, 24 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pembayaran',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text('${p.namaKos} · ${p.kode}',
                style: const TextStyle(fontSize: 14, color: kTeksRedup)),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: kLatar,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total bayar',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                  Text(formatRupiah(p.total),
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: kHarga)),
                ],
              ),
            ),
            const SizedBox(height: 14),
            const Text('Metode pembayaran',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
            ...DataService.daftarMetode.map((m) => ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  title: Text(m),
                  trailing: Icon(
                    m == _metode
                        ? Icons.radio_button_checked
                        : Icons.radio_button_off,
                    color: m == _metode ? kPrimary : kTeksRedup,
                  ),
                  onTap: () => setState(() => _metode = m),
                )),
            const SizedBox(height: 6),
            const Text(
              'Catatan: ini simulasi pembayaran untuk tugas kuliah. '
              'Tidak ada uang yang diproses.',
              style: TextStyle(fontSize: 12, color: kTeksRedup),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _proses ? null : _konfirmasi,
                style: ElevatedButton.styleFrom(
                  backgroundColor: kPrimary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Konfirmasi pembayaran',
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
