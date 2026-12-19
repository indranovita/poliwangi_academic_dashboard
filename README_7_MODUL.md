# Dashboard Academic TRPL — Dokumentasi Praktikum Modul 1–7

> **Nama:** Indra Novita Artika Devi  
> **NIM:** 362558302137  
> **Kelas / Program Studi:** 2A / Sarjana Terapan Teknologi Rekayasa Perangkat Lunak  
> **Mata Kuliah:** Pemrograman Perangkat Bergerak  
> **Framework:** Flutter  
> **Bahasa:** Dart

Dokumen ini menjelaskan susunan project dan ringkasan pekerjaan praktikum dari Modul 1 sampai Modul 7. Uraian disusun berdasarkan struktur source code yang tersedia pada repository. Detail yang belum dapat dipastikan dari source ditandai sebagai hal yang perlu dilengkapi atau diverifikasi.

---

## Daftar Isi

- [Deskripsi Project](#deskripsi-project)
- [Teknologi dan Dependensi](#teknologi-dan-dependensi)
- [Persiapan dan Cara Menjalankan](#persiapan-dan-cara-menjalankan)
- [Struktur Folder](#struktur-folder)
- [Modul 1 — Pengenalan Flutter dan Persiapan Project](#modul-1--pengenalan-flutter-dan-persiapan-project)
- [Modul 2 — Declarative UI dan Responsive Layout](#modul-2--declarative-ui-dan-responsive-layout)
- [Modul 3 — Navigasi dan State Management KRS](#modul-3--navigasi-dan-state-management-krs)
- [Modul 4 — Future dan REST API Dasar](#modul-4--future-dan-rest-api-dasar)
- [Modul 5 — Penyimpanan Data Lokal](#modul-5--penyimpanan-data-lokal)
- [Modul 6 — Authentication](#modul-6--authentication)
- [Modul 7 — MVVM](#modul-7--mvvm)
- [Pemeriksaan dan Pengujian](#pemeriksaan-dan-pengujian)
- [Catatan Pengembangan](#catatan-pengembangan)

---

## Deskripsi Project

**Dashboard Academic TRPL** merupakan project pembelajaran aplikasi mobile berbasis Flutter yang dikembangkan secara bertahap melalui tujuh modul praktikum. Project ini memuat contoh penerapan antarmuka deklaratif, layout responsif, navigasi, pengelolaan state, komunikasi API, penyimpanan lokal, autentikasi, dan pola arsitektur MVVM.

Pada source saat ini, `lib/main.dart` menjalankan `Modul07App`. Modul-modul sebelumnya tetap disimpan dalam folder masing-masing agar implementasi setiap materi dapat dipelajari dan dikembangkan secara terpisah.

## Teknologi dan Dependensi

Dependensi yang tercantum pada `pubspec.yaml`:

| Dependensi | Kegunaan |
|---|---|
| `flutter` | Framework utama aplikasi |
| `cupertino_icons` | Ikon bergaya Cupertino |
| `go_router` | Pengaturan navigasi dan routing |
| `flutter_riverpod` | Pengelolaan state dan dependency pada modul yang menggunakannya |
| `dio` | HTTP client |
| `http` | HTTP client |
| `shared_preferences` | Penyimpanan pasangan key-value sederhana |
| `flutter_test` | Dukungan pengujian Flutter |
| `flutter_lints` | Aturan lint untuk menjaga kualitas kode |

> Versi SDK dan dependensi mengikuti nilai yang tertulis pada `pubspec.yaml` dan `pubspec.lock` project. Periksa kembali versi Flutter yang diminta dosen sebelum praktikum atau pengumpulan.

## Persiapan dan Cara Menjalankan

Pastikan Flutter SDK dan perangkat target sudah tersedia.

```bash
flutter --version
flutter doctor -v
flutter devices
```

Ambil dependensi project:

```bash
flutter pub get
```

Jalankan aplikasi pada perangkat yang tersedia:

```bash
flutter run
```

Jika ingin memilih perangkat tertentu:

```bash
flutter run -d ID_PERANGKAT
```

Untuk memeriksa kualitas kode:

```bash
flutter analyze
dart format lib
```

---

## Struktur Folder

Gambaran folder utama yang relevan:

```text
poliwangi_academic_dashboard/
├── lib/
│   ├── main.dart
│   ├── modul_02/
│   ├── modul_03/
│   ├── modul_04/
│   ├── modul_05/
│   ├── modul_06/
│   └── modul_07/
├── 02-week-2/
│   ├── README.md
│   └── screenshots/
├── 03-week-3/
│   └── README.md
├── 04-week-4/
│   └── README.md
├── 05-week-5/
│   └── README.md
├── pubspec.yaml
├── pubspec.lock
└── analysis_options.yaml
```

Folder laporan atau screenshot untuk modul lain dapat ditambahkan sesuai kebutuhan pengumpulan.

---

## Modul 1 — Pengenalan Flutter dan Persiapan Project

### Tujuan

Modul 1 menjadi tahap awal untuk menyiapkan lingkungan pengembangan Flutter, mengenali struktur project, menjalankan aplikasi, dan memahami siklus pengembangan dasar.

### Materi dan aktivitas

- Memeriksa instalasi Flutter dan Dart menggunakan `flutter --version`.
- Memeriksa kesiapan komponen pengembangan menggunakan `flutter doctor -v`.
- Memeriksa perangkat target menggunakan `flutter devices`.
- Mengenali struktur project Flutter, khususnya `lib/main.dart` dan `pubspec.yaml`.
- Menjalankan aplikasi menggunakan `flutter run`.
- Memahami perbedaan hot reload dan hot restart.
- Memeriksa kode menggunakan `flutter analyze` dan merapikan format dengan `dart format lib`.
- Mengelola perubahan project menggunakan Git.

### Catatan hasil pada repository

Entry point project saat ini berada di `lib/main.dart` dan menjalankan `Modul07App`. Dengan demikian, source yang tersedia saat ini bukan lagi aplikasi penghitung sederhana yang digunakan pada instruksi praktikum pengenalan Flutter. Jika dosen meminta bukti aplikasi latihan Modul 1 secara khusus, simpan implementasi atau bukti praktik tersebut secara terpisah agar tidak menimpa aplikasi utama.

### Bukti yang perlu dilengkapi

- [ ] Versi Flutter dan Dart.
- [ ] Hasil `flutter doctor -v`.
- [ ] Hasil `flutter devices`.
- [ ] Screenshot aplikasi latihan yang diminta pada Modul 1.
- [ ] Catatan hasil hot reload dan hot restart.
- [ ] Commit dan tag Git sesuai instruksi dosen.

---

## Modul 2 — Declarative UI dan Responsive Layout

### Tujuan

Menerapkan konsep Declarative UI dan membuat tampilan dashboard akademik yang menyesuaikan ukuran layar.

### Implementasi

Pada modul ini dibuat aplikasi **Academic Dashboard Poliwangi** menggunakan Flutter dan Material 3. Tema aplikasi menyediakan Light Theme dan Dark Theme.

Layout responsif menggunakan `LayoutBuilder` dengan breakpoint 600 dp:

- Lebar layar kurang dari 600 dp menampilkan daftar mata kuliah dalam satu kolom.
- Lebar layar 600 dp atau lebih menampilkan banner akademik dan daftar mata kuliah dalam layout yang lebih lebar/grid.

Fitur dan komponen yang digunakan:

- Filter kategori mata kuliah menggunakan `FilterChip`: Semua, Teori, dan Praktikum.
- Detail mata kuliah melalui `showModalBottomSheet`.
- Badge jumlah SKS pada kartu mata kuliah menggunakan `Stack` dan `Positioned`.
- Tema terpusat melalui `ThemeData` dan `ColorScheme.fromSeed`.
- Komponen dipisahkan menjadi `HeaderBanner`, `CourseCard`, halaman dashboard, dan model `Course`.

### Lokasi source

```text
lib/modul_02/
├── academic_dashboard_screen.dart
├── modul_02_app.dart
├── models/
│   └── course.dart
└── widgets/
    ├── course_card.dart
    └── header_banner.dart
```

### Bukti

Laporan Modul 2 tersedia di `02-week-2/README.md`. Screenshot yang dirujuk laporan berada di folder `02-week-2/screenshots/`.

---

## Modul 3 — Navigasi dan State Management KRS

### Tujuan

Menerapkan navigasi ant halaman dan pengelolaan state pada fitur Kartu Rencana Studi (KRS).

### Implementasi yang terlihat pada source

Modul ini menggunakan:

- `go_router` untuk konfigurasi navigasi.
- `flutter_riverpod` dan `ProviderScope` sebagai dasar pengelolaan state.
- Model `KrsCourse` untuk merepresentasikan data mata kuliah KRS.
- Provider KRS untuk mengelola data atau state KRS.
- Halaman daftar KRS, tambah KRS, dan detail mata kuliah.

### Lokasi source

```text
lib/modul_03/
├── modul_03_app.dart
├── models/
│   └── krs_course.dart
├── providers/
│   └── krs_provider.dart
├── router/
│   └── app_router.dart
└── screens/
    ├── add_krs_screen.dart
    ├── course_detail_screen.dart
    └── krs_list_screen.dart
```

### Cara menjalankan modul secara terpisah

Saat ini `main.dart` menjalankan Modul 7. Untuk menguji Modul 3, ubah sementara import dan widget pada `main.dart` menjadi `Modul03App`, atau gunakan entry point terpisah jika sudah disediakan.

### Bukti yang perlu dilengkapi

- [ ] Screenshot halaman daftar KRS.
- [ ] Screenshot halaman tambah KRS.
- [ ] Screenshot halaman detail mata kuliah.
- [ ] Catatan pengujian navigasi dan perubahan state.
- [ ] Penjelasan pengelolaan state yang digunakan.

---

## Modul 4 — Future dan REST API Dasar

### Tujuan

Memahami proses asynchronous menggunakan Future dan mengambil data melalui REST API.

### Implementasi yang terlihat pada source

Modul ini memiliki halaman daftar pengumuman, halaman detail pengumuman, model data, komponen kartu, dan service API.

Komponen utama:

- `Announcement` sebagai model data pengumuman.
- `AnnouncementApi` sebagai service untuk mengambil data.
- `AnnouncementListScreen` untuk menampilkan daftar pengumuman.
- `AnnouncementDetailScreen` untuk menampilkan detail.
- `AnnouncementCard` sebagai komponen kartu pengumuman.

Terdapat konfigurasi mode simulasi melalui konstanta `kModeSimulasi` yang membaca environment variable `SIMULASI`.

### Lokasi source

```text
lib/modul_04/
├── modul_04_app.dart
├── models/
│   └── announcement.dart
├── screens/
│   ├── announcement_detail_screen.dart
│   └── announcement_list_screen.dart
├── services/
│   └── announcement_api.dart
└── widgets/
    └── announcement_card.dart
```

### Menjalankan mode simulasi

Konfigurasi simulasi tersedia melalui `--dart-define`:

```bash
flutter run --dart-define=SIMULASI=true
```

Periksa implementasi `AnnouncementApi` untuk memastikan perilaku mode simulasi dan sumber data yang digunakan.

### Bukti yang perlu dilengkapi

- [ ] Screenshot daftar pengumuman.
- [ ] Screenshot detail pengumuman.
- [ ] Bukti kondisi loading, berhasil, dan gagal jika disyaratkan.
- [ ] Penjelasan alur Future dan permintaan REST API.

---

## Modul 5 — Penyimpanan Data Lokal

### Tujuan

Menerapkan penyimpanan data lokal agar data tugas dapat dikelola oleh aplikasi.

### Implementasi yang terlihat pada source

Modul ini memiliki model `Task`, service `TaskStorage`, halaman daftar tugas, dan widget `TaskTile`.

`TaskStorage` diberikan ke `TaskListScreen` sebagai dependency. Terdapat pilihan simulasi penundaan proses selama dua detik untuk membantu mengamati keadaan loading.

### Lokasi source

```text
lib/modul_05/
├── modul_05_app.dart
├── models/
│   └── task.dart
├── screens/
│   └── task_list_screen.dart
├── services/
│   └── task_storage.dart
└── widgets/
    └── task_tile.dart
```

### Menjalankan simulasi loading

```bash
flutter run --dart-define=LAMBAT=true
```

Tanpa parameter tersebut, nilai penundaan diatur menjadi nol.

> Periksa isi `task_storage.dart` untuk mengetahui mekanisme penyimpanan yang benar-benar digunakan. Jangan menyimpulkan bahwa data sudah persisten sebelum menguji apakah data tetap tersedia setelah aplikasi ditutup dan dibuka kembali.

### Bukti yang perlu dilengkapi

- [ ] Screenshot daftar tugas.
- [ ] Bukti tambah, ubah, atau hapus tugas sesuai fitur yang tersedia.
- [ ] Bukti data setelah aplikasi dijalankan kembali.
- [ ] Penjelasan mekanisme penyimpanan lokal.

---

## Modul 6 — Authentication

### Tujuan

Menerapkan alur autentikasi pengguna dan pengelolaan sesi pada aplikasi.

### Implementasi yang terlihat pada source

Folder Modul 6 memuat:

- `AuthApi` pada folder `services` untuk kebutuhan komunikasi autentikasi.
- `SesiPengguna` sebagai model sesi pengguna.
- `SesiMemori` untuk pengelolaan sesi di memori.
- `LoginScreen` sebagai halaman login.
- `FieldKataSandi` sebagai komponen input kata sandi.
- `KartuSesi` sebagai komponen tampilan informasi sesi.

Pada kode login terdapat enum `StatusAuth` dengan status `memeriksa`, `keluar`, `memproses`, `masuk`, dan `gagal`. Status tersebut merepresentasikan kondisi alur autentikasi.

### Lokasi source

```text
lib/modul_06/
├── models/
│   └── sesi_pengguna.dart
├── screens/
│   └── login_screen.dart
├── services/
│   ├── auth_api.dart
│   └── sesi_memori.dart
└── widgets/
    ├── field_kata_sandi.dart
    └── kartu_sesi.dart
```

### Bukti yang perlu dilengkapi

- [ ] Screenshot halaman login.
- [ ] Bukti proses autentikasi berhasil.
- [ ] Bukti penanganan autentikasi gagal.
- [ ] Bukti status sesi pengguna.
- [ ] Penjelasan proses login dan pengelolaan sesi.

---

## Modul 7 — MVVM

### Tujuan

Memisahkan tanggung jawab aplikasi ke dalam lapisan Model, View, dan ViewModel agar kode lebih terstruktur dan mudah dikembangkan.

### Implementasi yang terlihat pada source

Modul 7 menerapkan pemisahan beberapa lapisan:

- **Domain:** berisi entitas `Tugas`, kontrak `RepositoriTugas`, dan kelas `Kegagalan`.
- **Data:** berisi `SumberTugasMemori` dan implementasi `RepositoriTugasMemori`.
- **Presentation:** berisi `StateDaftarTugas` dan `ViewModelDaftarTugas`.
- **Screens:** berisi `DaftarTugasScreen` sebagai tampilan daftar tugas.
- **Widgets:** berisi `KartuTugas` sebagai komponen tampilan tugas.

Pada `Modul07App`, sumber data dan repositori dibuat lalu diberikan kepada `ViewModelDaftarTugas`. ViewModel kemudian digunakan oleh `DaftarTugasScreen`. ViewModel juga di-dispose ketika state aplikasi dibuang.

### Lokasi source

```text
lib/modul_07/
├── data/
│   ├── repositori_tugas_memori.dart
│   └── sumber_tugas_memori.dart
├── domain/
│   ├── kegagalan.dart
│   ├── repositori_tugas.dart
│   └── tugas.dart
├── presentation/
│   ├── state_daftar_tugas.dart
│   └── view_model_daftar_tugas.dart
├── screens/
│   └── daftar_tugas_screen.dart
├── widgets/
│   └── kartu_tugas.dart
└── modul_07_app.dart
```

### Entry point aplikasi

File `lib/main.dart` saat ini menjalankan:

```dart
import 'package:flutter/material.dart';
import 'modul_07/modul_07_app.dart';

void main() {
  runApp(const Modul07App());
}
```

Artinya, ketika menjalankan `flutter run` dari konfigurasi saat ini, aplikasi yang dibuka adalah implementasi Modul 7.

### Bukti yang perlu dilengkapi

- [ ] Screenshot halaman daftar tugas.
- [ ] Bukti interaksi fitur tugas.
- [ ] Penjelasan alur View, ViewModel, Repository, dan sumber data.
- [ ] Penjelasan pemisahan lapisan pada struktur project.

---

## Pemeriksaan dan Pengujian

Jalankan perintah berikut dari direktori utama project:

```bash
flutter pub get
dart format lib
flutter analyze
flutter test
flutter devices
```

Catat hasil pengujian setiap modul dengan format berikut:

| Elemen | Keterangan |
|---|---|
| Kondisi awal | Keadaan aplikasi sebelum diuji |
| Tindakan | Langkah yang dilakukan |
| Hasil yang diharapkan | Hasil sesuai kriteria praktikum |
| Hasil aktual | Hasil yang benar-benar muncul |
| Bukti | Nama file screenshot atau rekaman |

Contoh format catatan pengujian:

```text
Nama Modul:
Nama Pengujian:
Kondisi Awal:
Tindakan:
Hasil yang Diharapkan:
Hasil Aktual:
Status: Berhasil / Belum Berhasil
Bukti Screenshot:
```

## Catatan Pengembangan

1. Setiap modul memiliki folder source sendiri agar implementasi materi tidak tercampur.
2. `lib/main.dart` menentukan modul yang dijalankan sebagai aplikasi utama.
3. Sebelum mengganti entry point untuk mencoba modul lain, simpan perubahan terlebih dahulu.
4. Lengkapi README atau laporan masing-masing modul dengan hasil aktual, bukan hanya hasil yang diharapkan.
5. Tambahkan screenshot ke folder dokumentasi yang sesuai dan pastikan nama file pada Markdown cocok dengan nama file sebenarnya.
6. Jangan mencantumkan hasil pengujian, versi SDK, atau keberhasilan fitur yang belum benar-benar diperiksa.
7. Untuk pengumpulan, sertakan source code, dokumentasi, bukti screenshot, dan riwayat Git sesuai instruksi dosen.

---

## Kesimpulan

Project Dashboard Academic TRPL disusun sebagai latihan pengembangan aplikasi Flutter dari dasar hingga penerapan arsitektur MVVM. Ketujuh modul membahas tahapan yang saling melengkapi, mulai dari persiapan lingkungan dan pembuatan antarmuka, navigasi serta state management, komunikasi API, penyimpanan lokal, autentikasi, hingga pemisahan lapisan aplikasi menggunakan MVVM.

Dokumentasi ini menjadi panduan umum untuk memahami isi project. Status penyelesaian dan hasil setiap praktikum tetap perlu dibuktikan melalui source code, pengujian, dan screenshot aktual.
