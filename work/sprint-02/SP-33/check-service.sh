#!/usr/bin/env bash
# Скрипт проверки доступности сервиса (Вариант 3.3, SP-33)

URL="${1:-http://127.0.0.1:8080/api/health}"

HTTP_CODE=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 5 "$URL")

if [ -z "$HTTP_CODE" ] || [ "$HTTP_CODE" = "000" ]; then
    printf "ERROR: Сбой соединения\n" >&2
    exit 1
fi

if [ "$HTTP_CODE" -eq 200 ]; then
    printf "OK: Сервис доступен (HTTP %s)\n" "$HTTP_CODE"
    exit 0
else
    printf "ERROR: Сервис вернул ошибку (HTTP %s)\n" "$HTTP_CODE" >&2
    exit 1
fi
