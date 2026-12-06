# Guide ME

Aplikasi tour guide destinasi wisata di Pulau Batam, dibuat dengan Flutter sebagai proyek tim *Project-Based Learning* (PBL). Tampilan aplikasi berbahasa Inggris.

## Screenshot

| Home | Explore | Detail | About |
|---|---|---|---|
| ![Home](docs/screenshots/home.png) | ![Explore](docs/screenshots/explore.png) | ![Detail](docs/screenshots/detail.png) | ![About](docs/screenshots/about.png) |

Screenshot diambil di emulator (lebar 360 dp) dengan data contoh dan tanpa `MAPS_API_KEY`, sehingga peta tampil kosong.

## Fitur

- Beranda berisi destinasi ikonik Batam.
- Jelajah destinasi berdasarkan kategori.
- Halaman detail: foto, alamat, jam buka (jika tersedia), deskripsi, dan lokasi di Google Maps, termasuk peta layar penuh.
- Tarik untuk memuat ulang, serta data contoh bawaan saat server tidak bisa dihubungi.
- Material 3, tema terang dan gelap, label aksesibilitas, mendukung ukuran teks sistem.

## Tech stack

- Flutter 3 / Dart 3, Material 3
- [`google_maps_flutter`](https://pub.dev/packages/google_maps_flutter) dan [`http`](https://pub.dev/packages/http)
- Font Montserrat (lisensi OFL, lihat `assets/fonts/OFL.txt`)
- Backend proyek asli: endpoint PHP (kodenya tidak ada di repo ini)

> **Catatan:** domain backend asli (`exploreperjalanan.com`) sudah tidak aktif. Aplikasi otomatis menampilkan data contoh di `lib/data/sample_data.dart`. Isi dan koordinatnya perkiraan, hanya untuk demo.

## Menjalankan

```bash
flutter pub get
flutter run
```

### Memasang `MAPS_API_KEY`

Buat API key di Google Cloud Console, aktifkan *Maps SDK for Android* (dan *Maps JavaScript API* untuk web), lalu batasi key tersebut (package name + SHA-1 untuk Android, HTTP referrer untuk web). Tanpa key, aplikasi tetap berjalan tetapi peta kosong.

**Android:** tambahkan satu baris ke `android/local.properties` (file ini tidak ikut git):

```properties
MAPS_API_KEY=isi_key_kamu
```

Environment variable `MAPS_API_KEY` juga dibaca sebagai cadangan (mis. untuk CI).

**Web:** `web/index.html` hanya berisi placeholder `__MAPS_API_KEY__`. Build dengan skrip berikut, yang menyisipkan key ke hasil build saja:

```bash
MAPS_API_KEY=isi_key_kamu tool/build_web.sh
```

`flutter run -d chrome` tidak menyisipkan key, jadi peta tidak tampil di mode itu.

## Pengujian

```bash
flutter analyze
flutter test
```

## Struktur

```
lib/
  main.dart          app dan navigasi bawah
  theme.dart         ColorScheme, tipografi, spacing
  Pages/             halaman
  widgets/           komponen bersama
  data/              model, repository, data contoh
  conn/              alamat endpoint
```

## Tim

Proyek tim PBL. Kontributor repo: [Rvouzz](https://github.com/Rvouzz), [RajaFarhann](https://github.com/RajaFarhann), dan [Jiiooo](https://github.com/Jiiooo).

## Lisensi

Lihat [LICENSE](LICENSE).
