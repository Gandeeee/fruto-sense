<p align="center">
  <img src="../logo.png" alt="Fruto-Sense Logo" width="120"/>
</p>

<h1 align="center">Fruto-Sense — Mobile App</h1>

<p align="center">
  Aplikasi Flutter untuk memindai buah — deteksi jenis, kematangan, dan kesegaran via kamera.
  <br>
  <a href="https://github.com/Gandeeee/fruto-sense"><strong>github.com/Gandeeee/fruto-sense »</strong></a>
</p>

---

## Tech Stack

| Teknologi | Versi |
|-----------|-------|
| Flutter | 3.41+ |
| Dart | 3.x |
| camera | ^0.11 |
| image_picker | ^1.1 |
| http | ^1.2 |
| provider | ^6.1 |

---

## Struktur

```
lib/
├── config/
│   └── app_config.dart      # Base URL server
├── models/                   # Data model (User, ScanHistory, dll)
├── providers/                # State management (Auth, Scan, dll)
├── screens/                  # Halaman (Home, Scan, Result, History, Profile, dll)
├── services/                 # API service layer
├── widgets/                  # Widget reusable
└── main.dart
```

---

## Setup

```bash
# 1. Install dependensi
flutter pub get

# 2. Sesuaikan IP server di lib/config/app_config.dart
#    static const String baseUrl = 'http://IP_KOMPUTER:8001';

# 3. Jalankan ke perangkat
flutter run

# Build APK
flutter build apk --release
```

> Pastikan perangkat Android/iOS dan komputer di **jaringan WiFi yang sama**.

---

## Konfigurasi IP

Edit `lib/config/app_config.dart`:

```dart
class AppConfig {
  static const String baseUrl = 'http://10.0.2.2:8001';  // emulator
  // static const String baseUrl = 'http://192.168.1.10:8001';  // fisik
}
```

---

## Halaman

| Halaman | Route | Fungsi |
|---------|-------|--------|
| Login | `/login` | Autentikasi pengguna |
| Register | `/register` | Pendaftaran akun baru |
| Home | `/` | Dashboard + ringkasan |
| Scan | `/scan` | Ambil foto buah |
| Result | `/result` | Hasil prediksi AI |
| History | `/history` | Riwayat scan |
| Profile | `/profile` | Edit profil & logout |
| Article | `/article` | Edukasi buah |

---

## API Endpoints (Backend)

Semua request HTTP mengarah ke Laravel backend di port **8001**:

| Method | Endpoint | Deskripsi |
|--------|----------|-----------|
| POST | `/api/login` | Login |
| POST | `/api/register` | Register |
| POST | `/api/scan` | Submit scan |
| GET | `/api/scan/history` | Riwayat scan |
| GET | `/api/user` | Data profil |
| PUT | `/api/user` | Update profil |
| GET | `/api/articles` | Artikel edukasi |
