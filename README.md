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

## Catatan Khusus untuk Yulio (Testing, Screenshot & Video)

- **Setup & Cek Versi:**
  - Clone repositori dengan `git clone https://github.com/mkharismaula/flutter_create_kelompok12.git`, lalu cek versi SDK dengan `flutter --version`.
  - Proyek dibuat pada Flutter `3.50.2` / Dart `3.14.2` menggunakan `package:material_ui/material_ui.dart`. Jika versi Flutter di laptop Anda `< 3.47`, ikuti catatan kompatibilitas di bagian **Prasyarat & Catatan Versi** di atas, atau lakukan uji bersama lewat Zoom *Share Screen* / *Remote Control*.
- **4 Screenshot Wajib (kirim ke Dania untuk Bab 4 Laporan):**
  1. **Gambar 1 (State Awal):** Daftar 4 tiket (`INSP-101` s.d. `INSP-104`) dengan panel log menampilkan `[INIT] Dataset INSP-101..INSP-104 dimuat ke state awal.`
  2. **Gambar 2 (`TC-01` — Skenario A):** Setelah ubah `INSP-101` ke `Terverifikasi` dan klik **Simpan & Pop Tanpa Result (Skenario A)** → chip tetap `Pending` dan log mencatat `Nilai balik = null | Status di daftar tetap: Pending`.
  3. **Gambar 3 (`TC-02` — Skenario B):** Setelah klik **Reset (`↻`)**, ubah `INSP-101` ke `Terverifikasi`, lalu klik **Simpan & Kembalikan Result (Skenario B)** → chip berubah menjadi `Terverifikasi` dan log mencatat `Hasil diterima (INSP-101) -> Status di daftar terbarui menjadi: Terverifikasi`.
  4. **Gambar 4 (`TC-03` — Pembatalan Skenario B):** Setelah ubah `INSP-102` ke `Terverifikasi` lalu klik tombol **Back (`←`)** tanpa menyimpan → chip tetap `Pending` dan log mencatat `Layar ditutup tanpa perubahan (result = null).`
- **Catatan `TC-04` (*Hot Reload*):**
  - Buka layar `Detail INSP-103` melalui **Uji Skenario B**, picu *Hot Reload* (tekan `r` di terminal `flutter run` atau tombol *Hot Reload* di VS Code), lalu catat perilaku aktualnya (rute `/detail-tiket` dan argumen `INSP-103` tetap bertahan) untuk dimasukkan ke tabel hasil Bab 4.
- **Moderator Zoom & Upload Video:**
  - Durasi video **10–15 menit**, menampilkan **demonstrasi eksperimen langsung (bukan hanya slide)** yang mencakup pendahuluan & hipotesis, penyiapan lingkungan, *live demo* `TC-01` s.d. `TC-04`, hasil, analisis, dan kesimpulan.
  - Pastikan seluruh anggota aktif (**Dania, Mukhamad, Yulio**) tampil/berbicara serta menyebutkan **Nama Lengkap, NIM, dan Peran**.
  - Unggah video ke **YouTube (*Unlisted*)** atau **Google Drive (*Anyone with the link can view*)**, uji tautan di jendela **Incognito**, lalu bagikan link ke Dania dan grup.

## Catatan Khusus untuk Dania (Sinkronisasi Laporan PDF)

- **Bab 3 (Lingkungan Eksperimen & Langkah Replikasi):** Ganti keterangan *DartPad* (`Flutter 3.50.3`) pada draf `.docx` ke spesifikasi lingkungan aktual proyek VS Code berikut agar sinkron dengan video demo:
  - **OS & Perangkat:** Windows 11 25H2 (Build `10.0.26200.9974`, x64).
  - **Framework & Bahasa:** Flutter SDK `3.50.2` (Channel Stable), Dart SDK `3.14.2` (DevTools `2.61.0`).
  - **Editor & Ekstensi:** Visual Studio Code `1.149.1` (`Flutter 3.148.0`, `Dart 3.148.0`).
  - **Target Eksekusi:** Sesuaikan dengan target yang direkam saat Zoom (Google Chrome `158.0.8127.108` Mobile Viewport via Flutter Web Debug Runner, atau Windows Desktop / Emulator Android jika dijalankan dari perangkat Yulio).
  - **Verifikasi Proyek:** `flutter analyze` (*No issues found*), `flutter test` (`5/5 passed`: `[INIT]`, `TC-01`, `TC-02` + Reset, `TC-03`, dan uji anti-overflow `360x640`), serta `flutter build web` berhasil.
  - **Repositori Replikasi:** Cantumkan `https://github.com/mkharismaula/flutter_create_kelompok12` pada Langkah Replikasi.
- **Bab 4 (Hasil & Screenshot):**
  - Perbarui hasil aktual `TC-04` sesuai hasil *Hot Reload* saat demo (bukan panel DartPad) dan sesuaikan keterangan **Gambar 1 s.d. Gambar 4** (hapus referensi DartPad).
  - Sisipkan **4 tangkapan layar aktual** dari Yulio (dapat ditata dalam grid 2×2 agar rapi dan tidak melebihi batas halaman).
- **Bab 5 (Analisis Keterkaitan Materi Sesi 1–5):**
  - Tambahkan poin analisis **Sesi 3 (*Activities and Intents*)** secara eksplisit (pada draf sebelumnya baru mencantumkan Sesi 1, Sesi 2, lalu langsung Sesi 4 & 5).
- **Bab 6 & Ekspor PDF:**
  - Isi tautan video final dari Yulio (pastikan sudah lolos uji buka di jendela **Incognito**).
  - Ekspor laporan final ke format **PDF maksimal 6 halaman** dan bagikan ke grup sebelum batas waktu.

## Pengingat Pengumpulan Bersama

- **Batas waktu:** **Minggu, 13 Desember 2026 pukul 23:59 WIB**.
- **Wajib unggah mandiri:** Setiap anggota mengunggah berkas PDF final dan tautan video yang sama pada akun LMS masing-masing sebelum tenggat waktu.

