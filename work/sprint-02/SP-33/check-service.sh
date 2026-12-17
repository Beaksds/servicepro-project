#!/usr/bin/env bash
# Скрипт проверки доступности сервиса (Вариант 3.3, SP-33)

URL="${1:-http://127.0.0.1:8080/api/health}"

# Получаем HTTP-статус; при сетевом сбое переменная будет пустой
HTTP_CODE=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 5 "$URL")

if [ "$HTTP_CODE" -eq 200 ]; then
    printf "OK: Сервис доступен (HTTP %s)\n" "$HTTP_CODE"
    exit 0
else
    printf "ERROR: Сервис вернул ошибку (HTTP %s)\n" "${HTTP_CODE:-000}" >&2
    exit 1
fi
