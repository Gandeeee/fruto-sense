<p align="center">
  <img src="../logo.png" alt="Fruto-Sense Logo" width="120"/>
</p>

<h1 align="center">Fruto-Sense — Backend API</h1>

<p align="center">
  REST API untuk Fruto-Sense — autentikasi, manajemen scan, dan penyimpanan data.
  <br>
  <a href="https://github.com/Gandeeee/fruto-sense"><strong>github.com/Gandeeee/fruto-sense »</strong></a>
</p>

---

## Tech Stack

| Teknologi | Versi |
|-----------|-------|
| Laravel | 11 |
| PHP | 8.2+ |
| Database | SQLite |
| Auth | Sanctum (token-based) |

---

## Struktur

```
backend/
├── app/
│   ├── Http/Controllers/     # Controller
│   ├── Models/               # Eloquent model
│   └── Services/             # Business logic
├── config/                   # Konfigurasi (CORS, app, dll)
├── database/
│   └── migrations/           # Skema tabel
├── routes/
│   └── api.php               # Endpoint API
├── storage/                  # File upload (foto)
└── .env.example              # Contoh konfigurasi
```

---

## Setup

```bash
cd backend

# 1. Salin konfigurasi
cp .env.example .env

# 2. Generate app key
php artisan key:generate

# 3. Migrasi database
php artisan migrate

# 4. Symlink storage
php artisan storage:link

# 5. (Opsional) Seed data
php artisan db:seed
```

> **Catatan:** Folder `vendor/` sudah termasuk di repo. Jika tidak ada, jalankan `composer install`.

---

## Menjalankan Server

```bash
php artisan serve --host=0.0.0.0 --port=8001
```

Server berjalan di `http://IP_KOMPUTER:8001`.

---

## API Endpoints

Semua endpoint menggunakan prefix `/api`.

### Auth
| Method | Endpoint | Auth | Deskripsi |
|--------|----------|------|-----------|
| POST | `/api/register` | - | Daftar akun baru |
| POST | `/api/login` | - | Login |
| POST | `/api/logout` | Token | Logout |

### Scan
| Method | Endpoint | Auth | Deskripsi |
|--------|----------|------|-----------|
| POST | `/api/scan` | Token | Kirim gambar untuk prediksi |
| GET | `/api/scan/history` | Token | Riwayat scan pengguna |

### User
| Method | Endpoint | Auth | Deskripsi |
|--------|----------|------|-----------|
| GET | `/api/user` | Token | Data profil |
| PUT | `/api/user` | Token | Update profil |
| POST | `/api/user/photo` | Token | Upload foto profil |

### Articles
| Method | Endpoint | Auth | Deskripsi |
|--------|----------|------|-----------|
| GET | `/api/articles` | - | Daftar artikel edukasi |

---

## Environment Variables

| Variable | Default | Deskripsi |
|----------|---------|-----------|
| `DB_CONNECTION` | sqlite | Database driver |
| `FASTAPI_URL` | http://localhost:8000 | URL AI Engine |
| `SESSION_DRIVER` | database | Session storage |
| `CACHE_STORE` | database | Cache storage |
| `QUEUE_CONNECTION` | database | Queue driver |

> Pastikan `FASTAPI_URL` sesuai dengan alamat AI Engine (FastAPI) yang berjalan di port **8000**.
