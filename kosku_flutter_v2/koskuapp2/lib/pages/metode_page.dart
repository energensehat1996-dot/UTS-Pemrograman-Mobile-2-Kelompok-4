import 'package:flutter/material.dart';

import '../constants.dart';
import '../services/data_service.dart';

/// Memilih metode pembayaran bawaan. Dipakai sebagai pilihan awal saat membayar.
class MetodePage extends StatelessWidget {
  const MetodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Metode Pembayaran',
            style: TextStyle(fontWeight: FontWeight.w800)),
        backgroundColor: kLatar,
      ),
      body: ValueListenableBuilder<String>(
        valueListenable: DataService.metode,
        builder: (context, dipilih, _) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Text('Pilih metode bawaan untuk pembayaran sewa.',
                  style: TextStyle(color: kTeksRedup)),
              const SizedBox(height: 12),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: DataService.daftarMetode.map((m) {
                    final aktif = m == dipilih;
                    return ListTile(
                      title: Text(m),
                      trailing: Icon(
                        aktif
                            ? Icons.radio_button_checked
                            : Icons.radio_button_off,
                        color: aktif ? kPrimary : kTeksRedup,
                      ),
                      onTap: () => DataService.setMetode(m),
                    );
                  }).toList(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
