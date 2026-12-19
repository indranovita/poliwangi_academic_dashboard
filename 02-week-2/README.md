# Laporan Praktikum Modul 02: Declarative UI & Responsive Layout

- **Nama**: [Indra Novita Artika Devi]
- **NIM**: [362558302137]
- **Kelas / Prodi**: 2A / Sarjana Terapan TRPL
- **Mata Kuliah**: Pemrograman Perangkat Bergerak (Semester 3)

---

## 1. Ringkasan Implementasi

Pada praktikum Modul 02, saya membuat aplikasi **Academic Dashboard Poliwangi** menggunakan Flutter dengan pendekatan Declarative UI dan Responsive Layout.

Aplikasi menggunakan Material 3 dengan dukungan Light Theme dan Dark Theme. Tampilan responsif dibuat menggunakan `LayoutBuilder` dengan breakpoint 600dp. Pada layar dengan lebar kurang dari 600dp, daftar mata kuliah ditampilkan dalam satu kolom menggunakan `ListView`. Pada layar dengan lebar 600dp atau lebih, tampilan menggunakan `Row` dengan banner akademik di sebelah kiri dan daftar mata kuliah dalam bentuk grid di sebelah kanan.

Aplikasi juga memiliki fitur filter kategori menggunakan `FilterChip`, yaitu **Semua, Teori, dan Praktikum**. Setiap kartu mata kuliah dapat ditekan untuk menampilkan informasi detail menggunakan `showModalBottomSheet`.

Pada `CourseCard`, digunakan `Stack` dan `Positioned` untuk menempatkan badge jumlah SKS pada bagian kanan atas kartu. Tema aplikasi dikelola secara terpusat melalui `MaterialApp` sehingga pengguna dapat berpindah antara Light Theme dan Dark Theme.

---

## 2. Bukti Tangkapan Layar (Running App)

| Mode Portrait (Light) | Mode Dark Theme | Mode Landscape / Tablet (2 Kolom) |
|---|---|---|
| ![Portrait](./screenshots/running_portrait_light.jpg) | ![Dark](./screenshots/running_portrait_dark.jpg) | ![Wide](./screenshots/running_tablet_wide.png) |

Screenshot menunjukkan tampilan aplikasi pada perangkat dengan ukuran layar yang berbeda serta penggunaan Light Theme dan Dark Theme.

---

## 3. Kendala Layout yang Dihadapi & Solusinya

- **Kendala**: Tampilan dashboard harus dapat menyesuaikan ukuran layar smartphone dan layar yang lebih lebar.

- **Solusi**: Menggunakan `LayoutBuilder` untuk membaca `BoxConstraints`. Pada lebar layar kurang dari 600dp digunakan layout satu kolom, sedangkan pada lebar 600dp atau lebih digunakan layout grid.

- **Kendala**: Badge SKS harus berada di bagian kanan atas kartu mata kuliah tanpa mengganggu isi kartu.

- **Solusi**: Menggunakan `Stack` dan `Positioned` untuk menempatkan badge SKS pada posisi kanan atas kartu.

- **Kendala**: Penggunaan `Spacer` pada kartu dapat menyebabkan masalah layout ketika tinggi parent tidak memiliki batas yang jelas.

- **Solusi**: Menggunakan `SizedBox` sebagai pengatur jarak dan menetapkan tinggi grid menggunakan `mainAxisExtent`.

- **Kendala**: Aplikasi membutuhkan tampilan Light Theme dan Dark Theme yang konsisten.

- **Solusi**: Menggunakan `ThemeData`, `ColorScheme.fromSeed`, `darkTheme`, dan `themeMode` pada `MaterialApp`.

---

## 4. Jawaban Pertanyaan Refleksi

### 1. Efisiensi Single-pass BoxConstraints

Single-pass BoxConstraints merupakan mekanisme Flutter dalam mengatur layout dengan memberikan batasan ukuran dari parent kepada child. Mekanisme ini membantu Flutter menentukan ukuran dan posisi widget secara terstruktur dan efisien.

Pada aplikasi ini, `LayoutBuilder` digunakan untuk membaca constraints dari parent sehingga aplikasi dapat menentukan layout berdasarkan lebar layar.

### 2. Kriteria Modularisasi Widget

Widget sebaiknya dimodularisasi ketika suatu bagian antarmuka memiliki fungsi tertentu, digunakan berulang, atau memiliki tanggung jawab yang jelas.

Pada aplikasi ini, komponen dipisahkan menjadi beberapa bagian seperti `HeaderBanner`, `CourseCard`, `AcademicDashboardScreen`, dan model `Course`. Pemisahan tersebut membuat kode lebih terstruktur, mudah dibaca, dan lebih mudah dikembangkan.

### 3. Manfaat M3 ThemeData Terpusat

Penggunaan Material 3 `ThemeData` secara terpusat membuat tampilan aplikasi menjadi lebih konsisten. Warna dan style komponen dapat mengikuti satu konfigurasi tema.

Pada aplikasi ini digunakan `ColorScheme.fromSeed` untuk menghasilkan skema warna dan disediakan Light Theme serta Dark Theme. Dengan demikian, perubahan tema dapat dilakukan secara terpusat tanpa harus mengatur warna setiap widget secara manual.

---

## Kesimpulan

Praktikum Modul 02 memberikan pemahaman mengenai Declarative UI, Material 3, dan Responsive Layout pada Flutter. Dengan menggunakan `LayoutBuilder`, aplikasi Dashboard Akademik TRPL dapat menyesuaikan tampilan berdasarkan ukuran layar. Penggunaan widget modular, filter kategori, Bottom Sheet, serta Light dan Dark Theme juga membuat aplikasi lebih terstruktur dan fleksibel.