# Kabtour Social – Aplikasi Mobile (Flutter + GetX)

Proyek ini adalah aplikasi mobile berbasis Flutter untuk mengelola konten sosial sederhana.
Fitur utamanya meliputi buat konten, lihat detail, edit, arsip/unarsip, hapus, pencarian, dan sorting.
Data tersimpan secara lokal (JSON) menggunakan path_provider.

## 🛠️ Teknologi yang Digunakan
- Flutter (UI utama)
- GetX (State Management & Navigation)
- Image Picker (ambil gambar dari galeri)
- Path Provider (simpan data lokal JSON)
- Dart (bahasa pemrograman)

## 📱 Fitur Utama
1. Manajemen Post (buat, edit, hapus, arsip/unarsip)
2. Pencarian & Sorting
3. Tab Konten (Semua, Aktif, Arsip)
4. Detail Post

## 📂 Struktur Folder
lib/
 ├─ main.dart
 ├─ models/
 │   └─ post.dart
 ├─ controllers/
 │   └─ post_controller.dart
 ├─ pages/
 │   ├─ main_screen.dart
 │   ├─ content_creation_screen.dart
 │   ├─ content_manager_screen.dart
 │   └─ detail_screen.dart

## ⚙️ Instalasi
```bash
flutter pub get
flutter run
```

Tambahkan di pubspec.yaml:
```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.6.6
  image_picker: ^1.0.0
  path_provider: ^2.0.14
```

## 📝 Cara Menggunakan
- Tambah Post Baru
- Kelola Konten (edit, arsip, hapus)
- Lihat Detail Post

## 📦 Penyimpanan Data
Data post disimpan sebagai JSON file di local storage menggunakan path_provider.

## 🧑‍💻 Keterangan Kode Penting
- Post Model: Menyimpan id, title, content, imagePath, isArchived, createdAt + copyWith.
- PostController: CRUD, arsip/unarsip, edit, delete, search, sort, save/load JSON.
- ContentCreationScreen: Form untuk tambah post.
- ContentManagerScreen: List view dengan TabBar, search, sort, popup menu edit/arsip/unarsip/hapus.
- DetailScreen: Lihat detail Post + tombol edit/arsip/hapus.

## 📄 Lisensi
Lihat file LICENSE.md

---
GitHub: https://github.com/arf11-99
