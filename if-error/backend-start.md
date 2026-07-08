# ⚠️ Server Gagal Dijalankan

## Gejala
- `php artisan serve` error atau langsung mati
- `uvicorn` error atau tidak bisa diakses
- Port sudah terpakai

## Penyebab & Solusi

### 1. Port sudah dipakai

```bash
# Cek apakah ada proses lain di port 8000 / 8001
lsof -i :8000
lsof -i :8001

# Matikan proses yang memakai port tersebut
kill -9 <PID>
```

### 2. .env belum dikonfigurasi

```bash
cd backend
cp .env.example .env
php artisan key:generate
```

### 3. Extension PHP kurang

```bash
# Cek PHP extension yang terinstall
php -m

# Pastikan extension berikut ada:
# - pdo_sqlite
# - sqlite3
# - mbstring
# - xml
# - curl
# - gd (untuk manipulasi gambar)
```

### 4. Izin folder storage kurang

```bash
cd backend
chmod -R 775 storage bootstrap/cache
```

### 5. FastAPI — Virtual environment belum diaktifkan

```bash
cd ai-engine
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```
