<p align="center">
  <img src="../logo.png" alt="Fruto-Sense Logo" width="120"/>
</p>

<h1 align="center">Fruto-Sense — AI Engine</h1>

<p align="center">
  FastAPI service untuk prediksi buah — tiga model MobileNetV2 berjalan paralel.
  <br>
  <a href="https://github.com/Gandeeee/fruto-sense"><strong>github.com/Gandeeee/fruto-sense »</strong></a>
</p>

---

## Tech Stack

| Teknologi | Versi |
|-----------|-------|
| FastAPI | 0.115+ |
| Python | 3.10+ |
| TensorFlow | 2.18 |
| NumPy | 2.x |

---

## Struktur

```
ai-engine/
├── app/
│   ├── config.py              # Settings dari .env
│   ├── schemas/
│   │   └── prediction.py      # Response model
│   ├── routers/
│   │   └── prediction_routes.py  # Endpoint /api/v1
│   ├── services/
│   │   └── model_service.py   # Load & inference 3 model
│   └── utils/
│       └── image_processing.py # Preprocessing image
├── models/                    # Model terlatih (.h5 + class_indices)
├── main.py                    # Entry point
├── requirements.txt           # Dependensi Python
└── .env.example               # Contoh konfigurasi
```

---

## Setup

```bash
cd ai-engine

# 1. Buat virtual environment
python3 -m venv .venv
source .venv/bin/activate  # macOS/Linux

# 2. Install dependensi
pip install -r requirements.txt

# 3. Salin konfigurasi
cp .env.example .env
```

---

## Menjalankan Server

```bash
uvicorn main:app --host 0.0.0.0 --port 8000 --reload
```

Server berjalan di `http://localhost:8000`.

---

## API Endpoints

### POST `/api/v1/predict`

Menerima file gambar, mengembalikan hasil prediksi dari 3 model.

**Request:**
- `multipart/form-data` dengan field `file` (jpg/png)

**Response:**
```json
{
  "fruit_type": "apple",
  "ripeness_status": "ripe",
  "freshness_level": "fresh",
  "confidence": {
    "fruit_type": 0.98,
    "ripeness_status": 0.95,
    "freshness_level": 0.91
  },
  "metrics": {
    "inference_time_seconds": 0.85,
    "payload_size_kb": 124.5
  }
}
```

### GET `/api/v1/health`

Cek status model (apakah semua model sudah ter-load).

**Response:**
```json
{
  "status": "healthy",
  "models_loaded": {
    "variety": true,
    "ripeness": true,
    "freshness": true
  }
}
```

### GET `/`

Root — cek apakah server hidup.

### GET `/docs`

Swagger UI dokumentasi API.

---

## Model

| Model | File | Arsitektur | Output |
|-------|------|-----------|--------|
| Variety | `model_variety_best.h5` | MobileNetV2 | Jenis buah (apel, pisang, jeruk) |
| Ripeness | `model_ripeness_finetuned.h5` | MobileNetV2 | Tingkat kematangan (mentah/matang/terlalu matang) |
| Freshness | `model_freshness_best.h5` | MobileNetV2 | Kesegaran (segar/tidak segar) |

Model terletak di `models/` dan di-load saat server start.

## Konfigurasi `.env`

| Variable | Default | Deskripsi |
|----------|---------|-----------|
| `MODEL_BASE_PATH` | `models` | Folder tempat model (.h5) dan class indices (.json) |
| `HOST` | 0.0.0.0 | Bind address |
| `PORT` | 8000 | Port server |
| `IMAGE_SIZE` | 224 | Input size untuk MobileNetV2 |
