# Kelompok 12 — Eksperimen *Activities and Intents* (Flutter)

Proyek eksperimen praktikum Mata Kuliah **Pemrograman Bergerak** dengan studi kasus **Validasi Status Tiket Inspeksi** (`INSP-101` s.d. `INSP-104`) untuk membandingkan mekanisme navigasi, pengiriman argumen, dan pengembalian data antar-layar di Flutter.

## Skenario Eksperimen

- **Skenario A (Navigasi Langsung Tanpa Nilai Balik):**
  Memanggil `Navigator.push` dengan `MaterialPageRoute` dan menutup layar detail via `Navigator.pop(context)` tanpa nilai balik (*return result*), sehingga status tiket pada layar daftar tidak berubah.
- **Skenario B (*Named Route* + Argumen Terstruktur + Nilai Balik):**
  Memanggil `Navigator.pushNamed('/detail-tiket', arguments: DetailTiketArgs(...))`, menunggu hasil dengan `await`, lalu mengembalikan objek `TiketInspeksi` baru lewat `Navigator.pop(context, tiketDiperbarui)` agar layar daftar memperbarui state melalui `setState()`.

## Prasyarat & Catatan Versi

- Proyek ini dibuat dan diverifikasi pada **Flutter SDK `3.50.2`** dan **Dart SDK `3.14.2`**.
- Kode pada `lib/main.dart` dan `test/widget_test.dart` menggunakan `package:material_ui/material_ui.dart` sesuai standar Flutter `3.50.2`.
- **Catatan kompatibilitas (jika menggunakan Flutter `< 3.47`):**
  1. Sesuaikan batasan `environment.sdk` pada `pubspec.yaml`.
  2. Hapus dependensi `material_ui` dari `pubspec.yaml`.
  3. Ubah import di `lib/main.dart` dan `test/widget_test.dart` menjadi `package:flutter/material.dart`.

## Cara Menjalankan & Verifikasi

Jalankan perintah berikut dari root folder proyek:

```powershell
flutter pub get
flutter analyze
flutter test
```

Untuk menjalankan aplikasi secara langsung:

```powershell
# Opsi 1: Jalankan di Google Chrome (tekan F12 lalu Ctrl+Shift+M untuk tampilan mobile)
flutter run -d chrome

# Opsi 2: Jalankan di Windows Desktop atau emulator/device Android yang terhubung
flutter run -d windows
flutter run
```

## Ringkasan Skenario Uji (`TC-01` s.d. `TC-04`)

1. **`TC-01` (`INSP-101` — Skenario A):**
   - Tekan **Uji Skenario A** pada tiket `INSP-101`.
   - Ubah status dropdown menjadi `Terverifikasi`, lalu klik **Simpan & Pop Tanpa Result (Skenario A)**.
   - **Hasil yang diamati:** status chip `INSP-101` pada daftar tetap `Pending` dan panel log mencatat `Nilai balik = null`.
2. **Reset Dataset:**
   - Tekan ikon **Refresh (`↻`)** di kanan atas AppBar untuk mengembalikan dataset ke kondisi awal (`[INIT]`).
3. **`TC-02` (`INSP-101` — Skenario B):**
   - Tekan **Uji Skenario B** pada tiket `INSP-101`.
   - Ubah status dropdown menjadi `Terverifikasi`, lalu klik **Simpan & Kembalikan Result (Skenario B)**.
   - **Hasil yang diamati:** status chip `INSP-101` pada daftar berubah menjadi `Terverifikasi` dan panel log mencatat `Hasil diterima (INSP-101)`.
4. **`TC-03` (`INSP-102` — Skenario B, Batal):**
   - Tekan **Uji Skenario B** pada tiket `INSP-102`.
   - Ubah status dropdown menjadi `Terverifikasi`, lalu tekan tombol **Back (`←`)** di AppBar tanpa menekan tombol simpan.
   - **Hasil yang diamati:** status chip `INSP-102` tetap `Pending` dan panel log mencatat `result = null`.
5. **`TC-04` (`INSP-103` — Skenario B, *Hot Reload*):**
   - Tekan **Uji Skenario B** pada tiket `INSP-103` hingga layar `Detail INSP-103` terbuka.
   - Tekan **`r`** di terminal `flutter run` (atau jalankan *Hot Reload* di VS Code).
   - **Hasil yang diamati:** rute `/detail-tiket` beserta argumen tiket `INSP-103` tetap bertahan setelah *Hot Reload*.
