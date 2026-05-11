# AutoDrive Showroom

AutoDrive Showroom adalah aplikasi showroom yang digunakan untuk mengelola inventaris kendaraan, menampilkan katalog mobil, harga, gambar, dan informasi detail kendaraan secara modern dan terstruktur.

## Fitur

- CRUD data mobil lengkap: tambah, list, detail, edit, hapus.
- Penyimpanan lokal menggunakan Sqflite.
- State management menggunakan Cubit.
- Filter status: Semua, Tersedia, Terjual.
- Sorting: Harga tertinggi, harga terendah, prioritas, deadline.
- Quick action untuk mengubah status mobil langsung dari card.
- UI dark premium dengan aksen biru dan merah.
- Empty state, loading state, error state, snackbar, dialog konfirmasi delete.

## Cara Pakai

1. Buat project Flutter baru:

```bash
flutter create autodrive_showroom
```

2. Replace folder `lib/` dan file `pubspec.yaml` dengan isi dari paket ini.
3. Jalankan:

```bash
flutter pub get
flutter run
```

## Struktur

```text
lib/
├── core/
├── data/
│   ├── datasource/
│   ├── models/
│   ├── repository/
├── domain/
│   ├── entities/
│   ├── repositories/
│   ├── usecases/
├── presentation/
│   ├── cubit/
│   ├── pages/
│   ├── widgets/
├── main.dart
```
# project-showroom-mobil
