# 🌐 Aplikasi Tidak Bisa Terhubung ke Server

## Gejala
- Aplikasi menampilkan "Connection Refused" atau "Tidak dapat terhubung"
- Loading terus-menerus tanpa respons
- Timeout setelah 15 detik

## Penyebab & Solusi

### 1. Server belum dijalankan

```bash
# Jalankan kedua server
bash scripts/start_servers.sh

# Atau manual:
cd ai-engine && source .venv/bin/activate && uvicorn main:app --host 0.0.0.0 --port 8000 &
cd backend && php artisan serve --host=0.0.0.0 --port=8001 &
```

### 2. Perangkat tidak satu jaringan WiFi

Pastikan ponsel dan laptop terhubung ke **WiFi yang sama**.

```bash
# Cek IP laptop
ifconfig | grep inet
# atau
ipconfig getifaddr en0
```

### 3. IP di konfigurasi Flutter salah

Buka `frontend/lib/config/app_config.dart` dan ganti IP:

```dart
class AppConfig {
  static const String baseUrl = 'http://IP_LAPTOP:8001';
  // Contoh: 'http://192.168.1.10:8001'
}
```

### 4. Firewall memblokir port

```bash
# Nonaktifkan firewall (macOS)
sudo pkill -f firewall
```
