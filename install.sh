#!/usr/bin/env bash
# Ubuntu/Debian serverida saytni o'rnatadi va ishga tushiradi.
set -euo pipefail
cd "$(dirname "$0")"
[ "$(id -u)" = 0 ] || { echo "Root sifatida ishga tushiring: sudo bash install.sh"; exit 1; }
if ! docker compose version >/dev/null 2>&1; then
  echo "Docker o'rnatilmoqda..."
  apt-get update -q
  apt-get install -y -q docker.io docker-compose-v2 || { echo "Docker o'rnatilmadi. https://docs.docker.com/engine/install/ bo'yicha o'rnatib, qayta ishga tushiring."; exit 1; }
fi
if [ ! -f .env ]; then
  read -rp "Domen (masalan himoya3d.uz): " DOMAIN
  read -rp "Administrator emaili: " AEMAIL
  [[ "$DOMAIN" =~ ^[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$ ]] || { echo "Domen noto'g'ri yozilgan"; exit 1; }
  [[ "$AEMAIL" =~ ^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$ ]] || { echo "Email noto'g'ri yozilgan"; exit 1; }
  rnd() { head -c 48 /dev/urandom | base64 | tr -dc 'a-zA-Z0-9' | head -c "$1"; }
  APASS="$(rnd 16)"
  umask 077
  awk -v d="$DOMAIN" -v p="$(rnd 32)" -v s="$(rnd 48)" -v e="$AEMAIL" -v a="$APASS" '
    /^DOMAIN=/{$0="DOMAIN=" d} /^DB_PASSWORD=/{$0="DB_PASSWORD=" p} /^SECRET_KEY=/{$0="SECRET_KEY=" s}
    /^ADMIN_EMAIL=/{$0="ADMIN_EMAIL=" e} /^ADMIN_PASSWORD=/{$0="ADMIN_PASSWORD=" a} {print}' .env.example > .env
  umask 022
fi
mkdir -p backups && chmod 700 backups
docker compose up -d --build
val() { grep "^$1=" .env | head -1 | cut -d= -f2-; }
echo
echo "Tayyor: https://$(val DOMAIN)"
echo "Administrator: $(val ADMIN_EMAIL)"
if [ -n "${APASS:-}" ]; then echo "Vaqtinchalik parol: $APASS  (kirgach, 'Hisob' oynasida almashtiring)"; fi
