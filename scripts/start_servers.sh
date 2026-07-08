#!/bin/bash
# Start all servers for Fruto-Sense
# Jalankan dari root repo: bash scripts/start_servers.sh

BASE_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "=== Stopping any existing servers ==="
pkill -f 'uvicorn main:app' 2>/dev/null
pkill -f 'artisan serve' 2>/dev/null
sleep 1

echo "=== Starting FastAPI (AI Engine) on :8000 ==="
cd "$BASE_DIR/ai-engine"
nohup python3 -m uvicorn main:app --host 0.0.0.0 --port 8000 > fastapi.log 2>&1 &
echo "FastAPI PID: $!"

echo "=== Starting Laravel (Backend) on :8001 ==="
cd "$BASE_DIR/backend"
nohup php artisan serve --host=0.0.0.0 --port=8001 > laravel.log 2>&1 &
echo "Laravel PID: $!"

echo ""
echo "=== Servers started! ==="
echo "FastAPI (AI):  http://localhost:8000"
echo "Laravel (API): http://localhost:8001"
echo ""
echo "To stop: pkill -f 'uvicorn main:app' && pkill -f 'artisan serve'"
