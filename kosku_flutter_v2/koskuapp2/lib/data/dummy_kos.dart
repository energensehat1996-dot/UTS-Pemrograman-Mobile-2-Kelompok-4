import '../models/kos.dart';

// Data contoh. Ganti dengan data kos milikmu sendiri.
const List<Kos> daftarKos = [
  Kos(
    id: '1',
    nama: 'Kos Melati Putri',
    tipe: 'Putri',
    alamat: 'Jl. Contoh No. 12',
    jarak: '0,8 km dari kampus',
    deskripsi:
        'Kos putri yang tenang dan bersih, dekat kampus dan minimarket. '
        'Tersedia dapur bersama, area parkir motor, dan akses 24 jam.',
    harga: 850000,
    rating: 4.8,
    jumlahUlasan: 36,
    fasilitas: ['Wi-Fi', 'Kasur & lemari', 'KM dalam', 'AC'],
    namaPemilik: 'Ibu Sari',
    noWa: '081234567890',
  ),
  Kos(
    id: '2',
    nama: 'Kos Anggrek Residence',
    tipe: 'Putra',
    alamat: 'Jl. Contoh No. 25',
    jarak: '1,2 km dari kampus',
    deskripsi:
        'Kos putra dengan kamar luas, parkir lega, dan ruang santai di '
        'lantai bawah. Lingkungan aman dengan penjaga malam.',
    harga: 1100000,
    rating: 4.6,
    jumlahUlasan: 21,
    fasilitas: ['Wi-Fi', 'Kasur & lemari', 'KM dalam', 'AC'],
    namaPemilik: 'Bapak Budi',
    noWa: '081298765432',
  ),
  Kos(
    id: '3',
    nama: 'Kos Mawar Asri',
    tipe: 'Campur',
    alamat: 'Jl. Contoh No. 40',
    jarak: '1,5 km dari kampus',
    deskripsi:
        'Kos campur dengan kamar terpisah per lantai. Harga bersahabat, '
        'cocok untuk mahasiswa yang ingin hemat.',
    harga: 750000,
    rating: 4.5,
    jumlahUlasan: 14,
    fasilitas: ['Wi-Fi', 'Kasur & lemari'],
    namaPemilik: 'Ibu Ani',
    noWa: '081311223344',
  ),
];
