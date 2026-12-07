# 📱 My To-Do App (Flutter)

> **Tugas Kelompok 1 - Pemrograman Mobile (Semester 7)**  
> **Dosen Pengampu:** Arigo, S.Kom., M.TI.  
> **Universitas Muhammadiyah Tangerang**

---

## 📋 Deskripsi Proyek

Aplikasi manajemen tugas harian modern, intuitif, dan responsif yang dibangun menggunakan **Flutter**. Dirancang dengan arsitektur **MVVM (Model - View - ViewModel)** yang bersih (*Clean Code*), modular, serta memisahkan logika bisnis dari tampilan antarmuka sehingga mudah untuk dipelihara dan dikembangkan lebih lanjut.

---

## ✨ Fitur Wajib & Spesifikasi (100% Terpenuhi)

Berdasarkan silabus tugas **Kelompok 1 (To-Do List App)**:

| No | Fitur Wajib | Status | File Komponen / Penjelasan |
|---|---|:---:|---|
| 1 | **Tambah Tugas Baru** | ✅ Selesai | [`lib/widgets/add_todo_field.dart`](lib/widgets/add_todo_field.dart) — Input teks & tombol `+` dengan validasi input kosong & feedback visual. |
| 2 | **Tandai Selesai / Belum** | ✅ Selesai | [`lib/widgets/todo_item_tile.dart`](lib/widgets/todo_item_tile.dart) — Indikator lingkaran interaktif & coret teks otomatis saat tugas selesai. |
| 3 | **Filter (Semua / Aktif / Selesai)** | ✅ Selesai | [`lib/widgets/todo_filter_bar.dart`](lib/widgets/todo_filter_bar.dart) — Filter bar berbasis segmented tabs dengan badge jumlah tugas real-time. |
| 4 | **Hapus Tugas** | ✅ Selesai | [`lib/widgets/todo_item_tile.dart`](lib/widgets/todo_item_tile.dart) — Dialog konfirmasi sebelum hapus, swipe-to-delete, serta fitur **Undo (Batalkan)** via SnackBar. |
| 5 | **Simpan ke Local Storage** | ✅ Selesai | [`lib/services/storage_service.dart`](lib/services/storage_service.dart) — Penyimpanan persisten lokal menggunakan `shared_preferences` dengan serialisasi JSON. Data tetap tersimpan meski aplikasi ditutup. |
| 6 | **Counter Tugas** | ✅ Selesai | [`lib/widgets/todo_counter.dart`](lib/widgets/todo_counter.dart) — Menampilkan status aktif *"X tugas tersisa"* dan persentase progress bar penyelesaian. |

---

## 🏗️ Struktur Proyek (Clean Architecture & Modular)

Sesuai permintaan instruksi, kode telah dipecah menjadi modul-modul terpisah per fungsi:

```
lib/
├── constants/
│   └── app_theme.dart          # Palet warna modern dark UI (Slate & Emerald Neon) & konfigurasi ThemeData
├── models/
│   ├── todo_model.dart         # Data model To-Do item (id, title, isCompleted, createdAt, JSON serializer)
│   └── todo_filter.dart        # Enum dan ekstensi filter (all, active, completed)
├── services/
│   └── storage_service.dart    # Layer persistensi lokal (SharedPreferences CRUD)
├── viewmodels/
│   └── todo_viewmodel.dart     # State management & business logic (ChangeNotifier)
├── widgets/
│   ├── add_todo_field.dart     # Widget modular: Form input & tombol tambah tugas
│   ├── todo_filter_bar.dart    # Widget modular: Segmented filter (Semua, Aktif, Selesai)
│   ├── todo_item_tile.dart     # Widget modular: Card tugas individual (checkbox, swipe, delete)
│   ├── todo_counter.dart       # Widget modular: Ringkasan jumlah tugas tersisa & progress bar
│   └── empty_todo_state.dart   # Widget modular: Tampilan kosong ketika filter/daftar tugas nihil
├── screens/
│   └── todo_home_screen.dart   # Halaman utama yang mengintegrasikan seluruh widget modular
└── main.dart                   # Entry point aplikasi dengan MultiProvider
```

---

## 🎨 UI/UX Design

- **Theme:** Dark Mode Modern (Slate Dark `#0F172A` & `#1E293B`) dengan aksen Neon Emerald Green (`#10B981` / `#00E676`) yang sesuai dengan mockup pada panduan tugas.
- **Responsif:** Menggunakan padding dinamis dan Safe Area.
- **Feedback Interaktif:** SnackBar notifikasi saat menambah/menghapus tugas, serta tombol pembatalan aksi (**Undo**).

---

## 🚀 Panduan Menjalankan Aplikasi

### 1. Prasyarat
- Flutter SDK (versi >= 3.0.0)
- Android Studio / VS Code dengan ekstensi Flutter & Dart

### 2. Instalasi Dependensi
```bash
flutter pub get
```

### 3. Menjalankan Mode Debug / Development
Hubungkan perangkat Android (fisik / emulator) atau browser Chrome, lalu jalankan:
```bash
flutter run
```

### 4. Menjalankan Unit & Widget Test
Aplikasi telah dilengkapi dengan rangkaian automated test lengkap:
```bash
flutter test
```
Hasil:
```
00:00 +6: All tests passed!
```

### 5. Memeriksa Kualitas Kode (Static Analysis)
```bash
flutter analyze
```
Hasil:
```
No issues found!
```

### 6. Build APK Release
Untuk menghasilkan file APK rilis sesuai ketentuan tugas:
```bash
flutter build apk --release
```
File APK yang dihasilkan akan berada di:
`build/app/outputs/flutter-apk/app-release.apk`

---

## 👥 Anggota Kelompok 1

| No | Nama Mahasiswa | NIM | 
|:--:|----------------|:---:|
| 1  | (M Kifah Ibadurrahman) | (23552010180) | 
| 2  | (Djildhan Sulviramadhan) | (23552010140) | 
| 3  | (Faridz Naufal) | (23552010146) | 
| 4  | (Raihan Rahmat) | (23552010222) | 
| 5  | (Ridho Rachmadhillah Alshani) | (23552010162) | 

---

## 📄 Lisensi
Dibuat untuk keperluan akademik Tugas Besar Mata Kuliah Pemrograman Mobile S7.
