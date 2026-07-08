# 🤖 Prediksi AI Gagal

## Gejala
- Setelah mengambil foto, muncul error "Prediksi gagal"
- Hasil scan kosong atau tidak lengkap
- FastAPI mengembalikan error 500

## Penyebab & Solusi

### 1. AI Engine (FastAPI) tidak berjalan

```bash
# Cek apakah FastAPI hidup
curl http://localhost:8000/
# Harusnya balik: {"message":"FrutoSense AI Engine is running","docs":"/docs"}
```

Jika tidak:
```bash
cd ai-engine
source .venv/bin/activate
uvicorn main:app --host 0.0.0.0 --port 8000
```

### 2. Model AI tidak ditemukan

```bash
# Pastikan file model ada
ls -la ai-training/models/

# Harusnya ada file:
# - model_variety_best.h5
# - model_ripeness_finetuned.h5
# - model_freshness_best.h5
# - knn_*.pkl
# - class_indices_*.json
```

### 3. Path model di .env salah

Buka `ai-engine/.env` dan pastikan `MODEL_BASE_PATH` mengarah ke folder yang benar:

```env
MODEL_BASE_PATH=../ai-training/models
```

### 4. Cek log FastAPI

```bash
tail -f ai-engine/fastapi.log
# atau
cat ai-engine/fastapi.log | grep ERROR
```
