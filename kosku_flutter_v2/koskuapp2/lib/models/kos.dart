class Kos {
  final String id;
  final String nama;
  final String tipe; // Putri / Putra / Campur
  final String alamat;
  final String jarak;
  final String deskripsi;
  final int harga; // per bulan
  final double rating;
  final int jumlahUlasan;
  final List<String> fasilitas;
  final String namaPemilik;
  final String noWa; // format lokal, contoh: 081234567890

  const Kos({
    required this.id,
    required this.nama,
    required this.tipe,
    required this.alamat,
    required this.jarak,
    required this.deskripsi,
    required this.harga,
    required this.rating,
    required this.jumlahUlasan,
    required this.fasilitas,
    required this.namaPemilik,
    required this.noWa,
  });

  /// Link WhatsApp: 0812... diubah menjadi https://wa.me/62812...
  String get waLink => 'https://wa.me/62${noWa.substring(1)}';
}

/// Mengubah 850000 menjadi "Rp 850.000".
String formatRupiah(int angka) {
  final s = angka.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write('.');
    buf.write(s[i]);
  }
  return 'Rp $buf';
}
