class Pesanan {
  static const menunggu = 'Menunggu pembayaran';
  static const aktif = 'Aktif';
  static const selesai = 'Selesai';
  static const dibatalkan = 'Dibatalkan';

  final String kode;
  final String kosId;
  final String namaKos;
  final String ringkasan;
  final String status;
  final int total;

  const Pesanan({
    required this.kode,
    required this.kosId,
    required this.namaKos,
    required this.ringkasan,
    required this.status,
    required this.total,
  });

  /// Pesanan yang masih berjalan (tab Aktif).
  bool get berjalan => status == menunggu || status == aktif;

  Pesanan copyWith({String? status}) => Pesanan(
        kode: kode,
        kosId: kosId,
        namaKos: namaKos,
        ringkasan: ringkasan,
        status: status ?? this.status,
        total: total,
      );

  Map<String, dynamic> toJson() => {
        'kode': kode,
        'kosId': kosId,
        'namaKos': namaKos,
        'ringkasan': ringkasan,
        'status': status,
        'total': total,
      };

  factory Pesanan.fromJson(Map<String, dynamic> j) => Pesanan(
        kode: j['kode'] as String,
        kosId: j['kosId'] as String,
        namaKos: j['namaKos'] as String,
        ringkasan: j['ringkasan'] as String,
        status: j['status'] as String,
        total: j['total'] as int,
      );
}
