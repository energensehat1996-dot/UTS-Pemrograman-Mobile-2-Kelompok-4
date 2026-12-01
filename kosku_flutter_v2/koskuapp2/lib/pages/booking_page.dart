import 'package:flutter/material.dart';

import '../constants.dart';
import '../models/kos.dart';
import '../services/auth_service.dart';
import '../services/data_service.dart';
import '../utils/validator.dart';
import '../widgets/bayar_sheet.dart';

class BookingPage extends StatefulWidget {
  final Kos kos;

  const BookingPage({super.key, required this.kos});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  static const int _deposit = 300000;
  static const List<int> _opsiDurasi = [1, 3, 6, 12];

  final _formKey = GlobalKey<FormState>();
  // Nama dan nomor WhatsApp diisi otomatis dari akun yang login.
  final _namaC =
      TextEditingController(text: AuthService.aktif.value?.nama ?? '');
  final _waC = TextEditingController(text: AuthService.aktif.value?.hp ?? '');
  DateTime? _tanggal;
  int _durasi = 3;
  bool _menyimpan = false;

  int get _sewa => widget.kos.harga * _durasi;
  int get _total => _sewa + _deposit;

  @override
  void dispose() {
    _namaC.dispose();
    _waC.dispose();
    super.dispose();
  }

  String _formatTanggal(DateTime d) {
    final hari = d.day.toString().padLeft(2, '0');
    final bulan = d.month.toString().padLeft(2, '0');
    return '$hari/$bulan/${d.year}';
  }

  Future<void> _pilihTanggal() async {
    final sekarang = DateTime.now();
    final hasil = await showDatePicker(
      context: context,
      initialDate: _tanggal ?? sekarang,
      firstDate: sekarang,
      lastDate: DateTime(sekarang.year + 1, sekarang.month, sekarang.day),
    );
    if (hasil != null) {
      setState(() => _tanggal = hasil);
    }
  }

  Future<void> _lanjutBayar() async {
    if (!_formKey.currentState!.validate()) return;
    if (_tanggal == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih tanggal masuk dulu')),
      );
      return;
    }
    setState(() => _menyimpan = true);
    final pesanan = await DataService.tambahPesanan(
      kos: widget.kos,
      tanggal: _formatTanggal(_tanggal!),
      durasi: _durasi,
      total: _total,
    );
    if (!mounted) return;
    setState(() => _menyimpan = false);

    final bayarSekarang = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: const Text('Pesanan dibuat'),
        content: Text(
          'Pesanan ${pesanan.kode} untuk ${widget.kos.nama}, '
          '$_durasi bulan mulai ${_formatTanggal(_tanggal!)}.\n\n'
          'Total: ${formatRupiah(_total)}\n'
          'Pesanan tersimpan di menu Riwayat.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Bayar nanti'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Bayar sekarang'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    if (bayarSekarang == true) {
      final lunas = await tampilkanPembayaran(context, pesanan);
      if (!mounted) return;
      if (lunas) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pembayaran berhasil (simulasi)')),
        );
      }
    }
    if (!mounted) return;
    Navigator.of(context).popUntil((r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final kos = widget.kos;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pemesanan',
            style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: kLatar,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Ringkasan kos
              Card(
                elevation: 0,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Container(
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: const Color(0xFFCFE6E4),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Icon(Icons.home_work_outlined,
                            color: kPrimary),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(kos.nama,
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700)),
                            const SizedBox(height: 2),
                            Text('${formatRupiah(kos.harga)} /bulan',
                                style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w800,
                                    color: kHarga)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Tanggal masuk
              const Text('Tanggal masuk',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              InkWell(
                onTap: _pilihTanggal,
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  height: 52,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: kGaris),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          _tanggal == null
                              ? 'Pilih tanggal'
                              : _formatTanggal(_tanggal!),
                          style: TextStyle(
                            fontSize: 16,
                            color: _tanggal == null ? kTeksRedup : kTeksUtama,
                          ),
                        ),
                      ),
                      const Icon(Icons.calendar_today_outlined,
                          size: 20, color: kTeksRedup),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Durasi sewa
              const Text('Durasi sewa',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: _opsiDurasi.map((bln) {
                  return ChoiceChip(
                    label: Text('$bln bln'),
                    selected: _durasi == bln,
                    onSelected: (_) => setState(() => _durasi = bln),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _namaC,
                decoration: inputDekor('Nama penghuni', hint: 'Nama lengkap'),
                validator: validasiNama,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _waC,
                keyboardType: TextInputType.phone,
                decoration:
                    inputDekor('Nomor WhatsApp', hint: '08xxxxxxxxxx'),
                validator: validasiHp,
              ),
              const SizedBox(height: 16),
              // Rincian biaya
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    _barisBiaya('Sewa $_durasi bulan', formatRupiah(_sewa)),
                    const SizedBox(height: 8),
                    _barisBiaya('Deposit', formatRupiah(_deposit)),
                    const Divider(height: 24),
                    _barisBiaya('Total', formatRupiah(_total), tebal: true),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _menyimpan ? null : _lanjutBayar,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: kPrimary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: const Text('Lanjut ke Pembayaran',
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

  Widget _barisBiaya(String label, String nilai, {bool tebal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
              fontSize: tebal ? 16 : 14,
              fontWeight: tebal ? FontWeight.w800 : FontWeight.w400,
              color: tebal ? kTeksUtama : kTeksRedup,
            )),
        Text(nilai,
            style: TextStyle(
              fontSize: tebal ? 16 : 14,
              fontWeight: tebal ? FontWeight.w800 : FontWeight.w400,
              color: tebal ? kHarga : kTeksRedup,
            )),
      ],
    );
  }
}
