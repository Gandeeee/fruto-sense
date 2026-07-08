<p align="center">
  <img src="logo.png" alt="Fruto-Sense Logo" width="200"/>
</p>

<h1 align="center">🍏 Fruto-Sense</h1>

<p align="center">
  <em>Aplikasi pemindaian buah cerdas — deteksi jenis, kematangan, dan kesegaran buah secara real-time berbasis AI.</em>
  <br>
  Dibangun dengan Flutter + Laravel + FastAPI + TensorFlow/KNN
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.41-blue?logo=flutter" alt="Flutter"/>
  <img src="https://img.shields.io/badge/Laravel-11-red?logo=laravel" alt="Laravel"/>
  <img src="https://img.shields.io/badge/FastAPI-0.115-green?logo=fastapi" alt="FastAPI"/>
  <img src="https://img.shields.io/badge/TensorFlow-2.18-orange?logo=tensorflow" alt="TensorFlow"/>
  <img src="https://img.shields.io/badge/license-MIT-yellow" alt="License"/>
</p>

---

## 📋 Daftar Isi

- [Tentang](#tentang)
- [Fitur](#fitur)
- [Tech Stack](#tech-stack)
- [Struktur Proyek](#struktur-proyek)
- [Panduan Instalasi](#panduan-instalasi)
  - [1. Clone Repository](#1-clone-repository)
  - [2. Backend (Laravel)](#2-backend-laravel)
  - [3. AI Engine (FastAPI)](#3-ai-engine-fastapi)
  - [4. Frontend (Flutter)](#4-frontend-flutter)
  - [5. Menjalankan Semua Server](#5-menjalankan-semua-server)
- [Penggunaan Aplikasi](#penggunaan-aplikasi)
- [Troubleshooting](#troubleshooting)
- [Tim Pengembang](#tim-pengembang)

---

## 🧠 Tentang

**Fruto-Sense** adalah aplikasi mobile cerdas yang mampu mengidentifikasi buah hanya melalui kamera ponsel. Dengan memanfaatkan model deep learning (TensorFlow) dan machine learning (KNN), aplikasi ini dapat menentukan:

1. **Jenis buah** — apel, pisang, jeruk, dan lainnya
2. **Tingkat kematangan** — mentah, matang, atau terlalu matang
3. **Tingkat kesegaran** — segar atau tidak segar

Cocok digunakan untuk edukasi, industri ritel buah, atau kebutuhan pribadi sehari-hari.

---

## ✨ Fitur

| Fitur | Keterangan |
|-------|-----------|
| 📸 **Scan Kamera** | Ambil foto buah langsung dari kamera atau galeri |
| 🤖 **Prediksi AI** | Deteksi jenis, kematangan, dan kesegaran dalam satu kali scan |
| 📊 **Riwayat Scan** | Semua hasil scan tersimpan dan bisa dilihat kapan saja |
| 👤 **Manajemen Profil** | Edit foto profil dan data akun |
| 🔐 **Autentikasi** | Register, login, dan logout dengan token Sanctum |
| 🚀 **Real-time** | Prediksi cepat dengan response di bawah 3 detik |

---

## 🛠 Tech Stack

```
📱 Mobile App     → Flutter (Dart)
⚙️ Backend API    → Laravel 11 (PHP)
🧠 AI Engine      → FastAPI (Python)
🔬 Model AI       → TensorFlow & Scikit-Learn (KNN)
💾 Database       → SQLite
🔐 Autentikasi    → Laravel Sanctum
```

---

## 🗂 Struktur Proyek

```
fruto-sense/
├── .gitignore                # File dan folder yang diabaikan Git
├── README.md                 # Dokumentasi utama (file ini)
├── logo.png                  # Logo Fruto-Sense
│
├── backend/                  # Laravel REST API
│   ├── app/                  #   Controller, Model, Service
│   ├── config/               #   Konfigurasi aplikasi
│   ├── database/             #   Migrasi dan seeder
│   ├── routes/               #   Definisi endpoint API
│   ├── storage/              #   File upload (foto profil, scan)
│   ├── artisan               #   CLI Laravel
│   └── .env.example          #   Contoh konfigurasi lingkungan
│
├── frontend/                 # Flutter Mobile App
│   ├── lib/                  #   Kode utama Dart
│   ├── android/              #   Konfigurasi Android
│   ├── ios/                  #   Konfigurasi iOS
│   ├── assets/               #   Gambar dan aset statis
│   └── pubspec.yaml          #   Manajemen dependensi Flutter
│
├── ai-engine/                # FastAPI AI Service
│   ├── app/                  #   Service dan utility
│   ├── main.py               #   Entry point server
│   ├── requirements.txt      #   Dependensi Python
│   └── .env.example          #   Contoh konfigurasi model
│
├── ai-training/              # Model AI & Notebooks
│   ├── models/               #   Model terlatih (.h5, .pkl)
│   ├── notebooks/            #   Jupyter Notebook untuk training
│   ├── test_real_world/      #   Gambar uji coba
│   └── requirements.txt      #   Dependensi Python untuk training
│
├── scripts/                  # Utilitas
│   └── start_servers.sh      #   Script menjalankan semua server
│
└── if-error/                 # Panduan troubleshooting
    ├── backend-start.md
    ├── connection-refused.md
    ├── auth-error.md
    ├── image-404.md
    └── scan-error.md
```

---

## 📦 Panduan Instalasi

### Persyaratan Sistem

| Komponen | Versi Minimal |
|----------|--------------|
| PHP | 8.2+ |
| Composer | 2.x |
| Python | 3.10+ |
| Flutter | 3.x |
| Node.js | 18+ (untuk frontend build) |

### 1. Clone Repository

```bash
git clone https://github.com/Gandeeee/fruto-sense.git
cd fruto-sense
```

### 2. Backend (Laravel)

```bash
cd backend

# Salin konfigurasi lingkungan
cp .env.example .env

# Generate app key
php artisan key:generate

# Jalankan migrasi database
php artisan migrate

# Buat symlink storage (untuk akses file publik)
php artisan storage:link

# (Opsional) Isi database dengan data contoh
php artisan db:seed
```

> **Catatan:** Folder `vendor/` sudah termasuk dalam repository. Jika tidak ada, jalankan `composer install`.

### 3. AI Engine (FastAPI)

```bash
cd ai-engine

# Buat virtual environment
python3 -m venv .venv
source .venv/bin/activate  # macOS/Linux

# Install dependensi
pip install -r requirements.txt

# Salin konfigurasi
cp .env.example .env
```

### 4. Frontend (Flutter)

```bash
cd frontend

# Install dependensi
flutter pub get
```

Sesuaikan alamat server di `lib/config/app_config.dart` dengan IP komputer Anda:

```dart
class AppConfig {
  static const String baseUrl = 'http://IP_ANDA:8001';
}
```

### 5. Menjalankan Semua Server

**Cara 1 — Gunakan script otomatis (dari root repo):**

```bash
bash scripts/start_servers.sh
```

**Cara 2 — Manual (3 terminal terpisah):**

```bash
# Terminal 1 — AI Engine
cd ai-engine
source .venv/bin/activate
uvicorn main:app --host 0.0.0.0 --port 8000

# Terminal 2 — Backend
cd backend
php artisan serve --host=0.0.0.0 --port=8001

# Terminal 3 — Flutter (ke perangkat)
cd frontend
flutter run
```

> **Pastikan perangkat Android/iOS dan komputer berada di jaringan WiFi yang sama.**

Setelah server berjalan, aplikasi akan mendeteksi server secara otomatis:
- **Android Emulator** → `10.0.2.2:8001`
- **Android/iOS fisik** → ganti IP di `app_config.dart`

---

## 📱 Penggunaan Aplikasi

1. **Buka aplikasi Fruto-Sense**
2. **Daftar akun baru** atau **login** jika sudah punya
3. **Tap ikon kamera** untuk memindai buah
4. **Ambil foto** dari kamera atau pilih dari galeri
5. **Tunggu hasil prediksi** — aplikasi akan menampilkan:
   - 🏷️ Jenis buah (Apel, Pisang, Jeruk, dll.)
   - 🟢 Tingkat kematangan (Mentah / Matang / Terlalu Matang)
   - ✅ Tingkat kesegaran (Segar / Tidak Segar)
6. **Lihat riwayat scan** di halaman History

---

## 🆘 Troubleshooting

Mengalami masalah? Lihat panduan berikut:

| Masalah | Panduan |
|---------|---------|
| ⚠️ Server gagal dijalankan | [backend-start.md](if-error/backend-start.md) |
| 🌐 Aplikasi tidak bisa terhubung ke server | [connection-refused.md](if-error/connection-refused.md) |
| 🔑 Login gagal atau timeout | [auth-error.md](if-error/auth-error.md) |
| 🖼️ Gambar/foto tidak muncul | [image-404.md](if-error/image-404.md) |
| 🤖 Prediksi AI gagal | [scan-error.md](if-error/scan-error.md) |

---

## 👥 Tim Pengembang

Proyek ini dikembangkan oleh Kelompok 1 — Tugas Besar Mata Kuliah PCD, APB, dan MTPP.

| Nama | Peran |
|------|-------|
| Muhammad Gandis Suastika | Mobile Developer (Flutter) |
| ... | ... |
| ... | ... |

---

<p align="center">
  Dibuat dengan ❤️ untuk tugas akhir semester
  <br>
  <a href="https://github.com/Gandeeee/fruto-sense">github.com/Gandeeee/fruto-sense</a>
</p>
