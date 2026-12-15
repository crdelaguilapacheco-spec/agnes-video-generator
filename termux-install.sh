#!/data/data/com.termux/files/usr/bin/bash
set -euo pipefail
cd "$(dirname "$0")"

echo "=== Agnes Video Generator · Instalación Termux ==="
pkg update -y
pkg upgrade -y
pkg install -y python git ffmpeg clang make rust libjpeg-turbo libpng freetype openssl libffi pkg-config curl

python -m pip install --upgrade pip setuptools wheel
python -m venv .venv
. .venv/bin/activate
python -m pip install --upgrade pip
echo "Instalando dependencias oficiales de Agnes..."
python -m pip install -r requirements.txt

mkdir -p .agnes_config .working_dir logs
echo
echo "Instalación terminada."
echo "Para iniciar: bash termux-start.sh"
echo "Después abre Agnes Video Generator en Android."
