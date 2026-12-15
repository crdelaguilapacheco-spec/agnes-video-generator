#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
cd "$(dirname "$0")"
if [ ! -x .venv/bin/python ]; then
  echo "Falta instalar Agnes. Ejecuta primero: bash termux-install.sh"
  exit 1
fi
if curl -fsS --max-time 2 http://127.0.0.1:8765/ >/dev/null 2>&1; then
  echo "Agnes ya está activo: http://127.0.0.1:8765"
  exit 0
fi
export HOST=127.0.0.1
export PORT=8765
mkdir -p logs
termux-wake-lock 2>/dev/null || true
nohup .venv/bin/python server.py >> logs/agnes-termux.log 2>&1 &
echo $! > .agnes-server.pid
for i in $(seq 1 60); do
  if curl -fsS --max-time 2 http://127.0.0.1:8765/ >/dev/null 2>&1; then
    echo "Agnes está listo: http://127.0.0.1:8765"
    echo "Abre la app Agnes Video Generator."
    exit 0
  fi
  sleep 2
done
echo "Agnes no respondió. Últimas líneas del registro:"
tail -n 60 logs/agnes-termux.log
exit 1
