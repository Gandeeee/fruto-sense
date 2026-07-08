<p align="center">
  <img src="../logo.png" alt="Fruto-Sense Logo" width="120"/>
</p>

<h1 align="center">Fruto-Sense — Scripts</h1>

<p align="center">
  Utilitas dan script untuk menjalankan Fruto-Sense.
  <br>
  <a href="https://github.com/Gandeeee/fruto-sense"><strong>github.com/Gandeeee/fruto-sense »</strong></a>
</p>

---

## Scripts

| File | Fungsi |
|------|--------|
| `start_servers.sh` | Menjalankan AI Engine (FastAPI) + Backend (Laravel) secara otomatis |

### `start_servers.sh`

Menyalakan kedua server dalam satu perintah:

```bash
bash scripts/start_servers.sh
```

Script ini akan:
1. Mengaktifkan virtual environment Python (`ai-engine/.venv`)
2. Menjalankan FastAPI di `http://0.0.0.0:8000`
3. Menjalankan Laravel di `http://0.0.0.0:8001`
4. Menampilkan log kedua server di terminal yang sama

> **Catatan:** Pastikan dependensi sudah terinstall sebelum menjalankan script ini. Lihat panduan instalasi di README utama.
