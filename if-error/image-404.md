# 🖼️ Gambar/Foto Tidak Muncul

## Gejala
- Foto profil tidak tampil (placeholder kosong)
- Preview hasil scan tidak muncul
- URL gambar mengembalikan 404

## Penyebab & Solusi

### 1. Symlink storage belum dibuat

```bash
cd backend
php artisan storage:link
```

Perintah ini membuat tautan `public/storage` → `storage/app/public`.

### 2. Folder upload belum ada

```bash
# Buat folder upload jika belum ada
mkdir -p backend/storage/app/public/scans
mkdir -p backend/storage/app/public/profile_photos
```

### 3. URL gambar salah

Pastikan URL gambar di database menggunakan path relatif, bukan absolut. Format yang benar:
```
/storage/scans/nama_file.jpg
/storage/profile_photos/nama_file.jpg
```

### 4. File benar-benar tidak ada

```bash
# Cek apakah file ada di storage
ls -la backend/storage/app/public/scans/
ls -la backend/storage/app/public/profile_photos/
```

Jika kosong, lakukan scan ulang atau upload ulang foto profil.
