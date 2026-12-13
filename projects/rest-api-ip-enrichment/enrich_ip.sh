#!/usr/bin/env bash
# Обогащение IP через REST API (ip-api.com): GET-запрос, JSON-ответ.
# Использование: ./enrich_ip.sh <IP>

IP="$1"
if [ -z "$IP" ]; then
  echo "Использование: $0 <IP-адрес>"
  exit 1
fi

echo "[*] Обогащаю $IP через ip-api.com (REST GET)..."
curl -s "http://ip-api.com/json/${IP}" | python3 -m json.tool
