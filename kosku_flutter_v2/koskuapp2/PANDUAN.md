# Panduan Mengerjakan Aplikasi KosKu (Flutter + VS Code)

Isi zip ini: folder `lib/` (semua kode Dart) dan file panduan ini.
Aplikasi punya 6 layar: Login, Beranda, Detail Kos (ada WhatsApp + Bagikan Lokasi), Pemesanan, Riwayat, Profil.

---

## Langkah 1 · Siapkan alat (sekali saja)

1. Pasang **Flutter SDK**: https://docs.flutter.dev/get-started/install (pilih sistem operasimu, lalu Android).
2. Pasang **Android Studio** (dibutuhkan untuk Android SDK dan emulator), buka sekali, lalu pasang *Android SDK* dan *Android SDK Command-line Tools*.
3. Di **VS Code**, buka Extensions (Ctrl+Shift+X), pasang **Flutter** (otomatis memasang Dart).
4. Buka terminal, jalankan:
   ```
   flutter doctor --android-licenses
   flutter doctor
   ```
   Semua centang hijau di bagian Flutter, Android toolchain, dan VS Code. Kalau ada tanda silang, ikuti petunjuk yang tertulis di situ.

## Langkah 2 · Buat proyek

Di VS Code tekan **Ctrl+Shift+P**, ketik **Flutter: New Project**, pilih **Application**, pilih folder, lalu beri nama `kosku` (huruf kecil semua).
Atau lewat terminal:
```
flutter create kosku
cd kosku
```

## Langkah 3 · Tambahkan paket `url_launcher`

Paket ini dipakai untuk membuka WhatsApp dan peta. Di terminal, di dalam folder proyek:
```
flutter pub add url_launcher
```
Di `pubspec.yaml` akan muncul baris `url_launcher: ^...` di bagian `dependencies`.

## Langkah 4 · Salin kode

1. Hapus isi lama `lib/main.dart`.
2. Salin **seluruh isi folder `lib/` dari zip ini** ke folder `lib/` proyekmu (timpa `main.dart`). Hasil akhirnya:

```
lib/
├── main.dart
├── constants.dart
├── models/kos.dart
├── data/dummy_kos.dart
├── utils/launcher.dart
├── widgets/kos_card.dart
└── pages/
    ├── login_page.dart
    ├── main_shell.dart
    ├── home_page.dart
    ├── detail_page.dart
    ├── booking_page.dart
    ├── history_page.dart
    └── profile_page.dart
```

## Langkah 5 · Izinkan membuka tautan di Android 11+

Buka `android/app/src/main/AndroidManifest.xml`. Cari tag `<manifest ...>`, lalu tambahkan blok `<queries>` **di dalamnya** (misalnya tepat di bawah baris pembuka `<manifest>`, sebelum `<application>`):

```xml
<queries>
    <intent>
        <action android:name="android.intent.action.VIEW" />
        <data android:scheme="https" />
    </intent>
</queries>
```
Tanpa ini, tombol WhatsApp dan Bagikan Lokasi bisa gagal di HP Android baru.

## Langkah 6 · Jalankan

1. Sambungkan HP Android (aktifkan *USB debugging*) **atau** buat emulator: `Ctrl+Shift+P` → **Flutter: Launch Emulator**.
2. Pilih perangkat di pojok kanan bawah VS Code.
3. Tekan **F5** (atau `flutter run` di terminal).
4. Saat aplikasi jalan, simpan file (Ctrl+S) untuk *hot reload*. Perubahan tampil tanpa menjalankan ulang.

Cara masuk: isi email apa saja yang ada tanda `@` dan kata sandi minimal 6 karakter.

Catatan: tombol WhatsApp dan Bagikan Lokasi butuh WhatsApp atau browser di perangkat. Di emulator tanpa WhatsApp, tautan akan terbuka di browser.

## Langkah 7 · Buat file APK

```
flutter build apk --release
```
Hasilnya ada di `build/app/outputs/flutter-apk/app-release.apk`. Kirim file itu ke HP untuk dipasang atau dikumpulkan ke dosen.

---

## Peta: layar di blueprint → file kode

| Layar | File | Widget utama |
|---|---|---|
| Login | `pages/login_page.dart` | `Form`, `TextFormField`, `ElevatedButton` |
| Menu bawah | `pages/main_shell.dart` | `NavigationBar`, `IndexedStack` |
| Beranda | `pages/home_page.dart` + `widgets/kos_card.dart` | `ListView.builder`, `ChoiceChip`, `TextField` |
| Detail Kos | `pages/detail_page.dart` | `Stack`, `GridView`, tombol WhatsApp dan Bagikan Lokasi |
| Pemesanan | `pages/booking_page.dart` | `showDatePicker`, `ChoiceChip`, `setState` |
| Riwayat | `pages/history_page.dart` | `TabBar`, `TabBarView`, `Card` |
| Profil | `pages/profile_page.dart` | `CircleAvatar`, `ListTile` |
| Data contoh | `data/dummy_kos.dart` | daftar objek `Kos` |

## Yang perlu kamu sesuaikan

- **Data kos**: ubah nama, harga, alamat, dan **nomor WhatsApp** di `data/dummy_kos.dart`. Nomor ditulis format lokal (`0812...`), aplikasi mengubahnya sendiri menjadi `62812...`.
- **Foto kos**: sekarang berupa ikon. Taruh gambar di folder `assets/`, daftarkan di `pubspec.yaml`:
  ```yaml
  flutter:
    assets:
      - assets/
  ```
  lalu ganti `Container(... Icon ...)` di `kos_card.dart` dan `detail_page.dart` dengan `Image.asset('assets/kos1.jpg', fit: BoxFit.cover)`. Tambahkan field `foto` di model `Kos`.
- **Nama pengguna** ("Rina Aulia"): ada di `home_page.dart` dan `profile_page.dart`. Ganti dengan namamu.
- **Warna tema**: ubah `kPrimary` di `constants.dart`.

## Kalau ada error

| Masalah | Solusi |
|---|---|
| `Target of URI doesn't exist: 'package:url_launcher/...'` | Jalankan `flutter pub add url_launcher`, lalu `flutter pub get`. |
| Tombol WhatsApp tidak membuka apa-apa | Pastikan Langkah 5 sudah dilakukan, lalu **jalankan ulang penuh** (stop lalu F5), bukan hot reload. |
| `flutter` tidak dikenali | Tambahkan folder `flutter/bin` ke PATH, lalu buka ulang VS Code. |
| Gradle / SDK error | Jalankan `flutter doctor -v` dan perbaiki yang bertanda silang. |
| Teks merah-kuning "overflow" di layar | Perkecil teks atau bungkus dengan `Expanded` / `SingleChildScrollView`. |

## Ide pengembangan (kalau dosen minta lebih)

1. Simpan data ke database lokal (`sqflite`) atau Firebase.
2. Tombol favorit yang benar-benar menyimpan.
3. Peta interaktif (`google_maps_flutter`) di halaman detail.
4. Login sungguhan dengan Firebase Authentication.


---

## Pembaruan v2: login sungguhan, daftar, pesanan tersimpan

Versi ini menambah dua paket. Jalankan di folder proyek (`kosku`):
```
flutter pub add shared_preferences crypto
```
Lalu salin ulang seluruh isi folder `lib/` (timpa), jalankan `flutter pub get`, dan `flutter run`.

Yang berubah:
- **Daftar & Login nyata**: akun disimpan di HP (kata sandi di-hash SHA-256). Login hanya berhasil dengan email + sandi yang sudah didaftarkan. Sesi tetap tersimpan sampai menekan Keluar.
- **Lupa kata sandi**: verifikasi email + nomor WhatsApp terdaftar, lalu buat sandi baru.
- **Pemesanan** tersimpan ke Riwayat (status Menunggu pembayaran), bisa Bayar (simulasi), Batalkan, dan Akhiri sewa.
- **Profil** menampilkan data akun asli; Data diri (ubah nama, nomor, sandi), Kos favorit, Metode pembayaran, dan Bantuan sudah berfungsi.
- **Favorit**: ikon hati di halaman Detail Kos.
- Data kos di `lib/data/dummy_kos.dart` masih contoh. Ganti nomor WhatsApp dengan nomor asli jika ingin tombol Chat benar-benar tersambung.
