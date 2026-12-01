/// Data akun pengguna yang tersimpan di perangkat.
class Akun {
  final String nama;
  final String email;
  final String hp;
  final String sandiHash; // sandi tidak disimpan polos, hanya hash SHA-256

  const Akun({
    required this.nama,
    required this.email,
    required this.hp,
    required this.sandiHash,
  });

  Akun copyWith({String? nama, String? hp, String? sandiHash}) => Akun(
        nama: nama ?? this.nama,
        email: email,
        hp: hp ?? this.hp,
        sandiHash: sandiHash ?? this.sandiHash,
      );

  Map<String, dynamic> toJson() =>
      {'nama': nama, 'email': email, 'hp': hp, 'sandiHash': sandiHash};

  factory Akun.fromJson(Map<String, dynamic> j) => Akun(
        nama: j['nama'] as String,
        email: j['email'] as String,
        hp: j['hp'] as String,
        sandiHash: j['sandiHash'] as String,
      );
}
