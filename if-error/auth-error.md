# 🔑 Login Gagal atau Timeout

## Gejala
- Tombol login/register tidak merespons
- Muncul "TimeoutException" setelah beberapa detik
- Tidak bisa masuk ke aplikasi

## Penyebab & Solusi

### 1. Backend tidak berjalan

```bash
# Cek apakah Laravel berjalan
curl -s -H "Accept: application/json" http://localhost:8001/api/user
# Harusnya balik: {"message":"Unauthenticated."}
```

Jika tidak ada respons:
```bash
cd backend
php artisan serve --host=0.0.0.0 --port=8001
```

### 2. Database belum dimigrasi

```bash
cd backend
php artisan migrate
```

### 3. Token kadaluarsa

Hapus data aplikasi di ponsel:
- **Android:** Settings → Apps → Fruto-Sense → Clear Data
- **iOS:** Settings → General → iPhone Storage → Fruto-Sense → Delete App

**Atau** install ulang aplikasi.

### 4. Debug — Cek log Laravel

```bash
tail -f backend/storage/logs/laravel.log
```

Cari pesan error seperti:
```
Route [login] not defined.
```
