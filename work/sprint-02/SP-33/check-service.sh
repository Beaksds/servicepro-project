#!/usr/bin/env bash
# Скрипт проверки доступности сервиса (Вариант 3.3, SP-33)

URL="${1:-http://127.0.0.1:8080/api/health}"

# Выполняем curl и сохраняем HTTP-статус и код завершения
HTTP_CODE=$(curl -sS -o /dev/null -w '%{http_code}' --max-time 5 "$URL")
CURL_EXIT=$?

if [ "$CURL_EXIT" -ne 0 ]; then
    printf "ERROR: Сбой соединения (curl exit code: %d)\n" "$CURL_EXIT" >&2
    exit 1
fi

if [ "$HTTP_CODE" -eq 200 ]; then
    printf "OK: Сервис доступен (HTTP %s)\n" "$HTTP_CODE"
    exit 0
else
    printf "ERROR: Сервис вернул ошибку (HTTP %s)\n" "$HTTP_CODE" >&2
    exit 1
fi
