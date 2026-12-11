#!/bin/bash
# Скрипт проверки доступности сервиса (Вариант 3.3, SP-33)

URL="http://127.0.0.1:8080/api/health"

# Выполняем запрос, получаем код ответа
HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" "$URL")

if [ "$HTTP_CODE" -eq 200 ]; then
    echo "OK: Сервис доступен (HTTP $HTTP_CODE)"
    exit 0
else
    echo "ERROR: Сервис недоступен или вернул ошибку (HTTP $HTTP_CODE)"
    exit 1
fi
