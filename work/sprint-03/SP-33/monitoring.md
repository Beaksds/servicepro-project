# S3-01 · monitoring.md

Вариант / код: 3.3 / SP-33

## 1. Осмотр стенда
- `docker compose ps`: [все контейнеры Up/healthy]
- `curl -i /api/health`: 200 OK, `{"status":"ok","database":"connected"}`
- `curl -i /api/info`: 200 OK, `{"company":"ServicePro","variant":"3.3","unit_code":"SP-33",...}`

## 2. Запросы в API-клиенте
- `GET /api/health` → 200 OK (скриншот 1)
- `GET /api/s3-check-SP-33` → 404 Not Found (скриншот 2)

## 3. Журнал Nginx
Фрагмент:@Beaksds ➜ /workspaces/pm01-infrastructure-lab (main) $ docker compose logs nginx | grep -E "api/health|api/s3-check-SP-33"er compose logs nginx | grep -E "api/health|api/s3-check-SP-33"
nginx-1  | 172.19.0.1 - - [11/Dec/2026:11:07:50 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [11/Dec/2026:13:23:21 +0000] "GET /api/health HTTP/1.1" 200 74 "http://127.0.0.1:8080/" "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 OPR/141.0.0.0 (Edition Yx GX)" "-"
nginx-1  | 172.19.0.1 - - [11/Dec/2026:13:26:51 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "bruno-runtime/4.4.0" "-"
nginx-1  | 172.19.0.1 - - [11/Dec/2026:13:40:00 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [11/Dec/2026:13:46:06 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [14/Dec/2026:07:14:22 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [14/Dec/2026:07:17:01 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [15/Dec/2026:08:56:21 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [15/Dec/2026:09:17:18 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [15/Dec/2026:09:21:02 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [16/Dec/2026:07:34:48 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [16/Dec/2026:07:39:05 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [17/Dec/2026:06:54:54 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [17/Dec/2026:10:51:06 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [17/Dec/2026:10:51:26 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [18/Dec/2026:07:40:19 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [24/Dec/2026:07:40:39 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "curl/8.5.0" "-"
nginx-1  | 172.19.0.1 - - [24/Dec/2026:07:42:36 +0000] "GET /api/health HTTP/1.1" 200 74 "-" "bruno-runtime/4.4.0" "-"
nginx-1  | 172.19.0.1 - - [24/Dec/2026:07:43:16 +0000] "GET /api/s3-check-SP-33 HTTP/1.1" 404 84 "-" "bruno-runtime/4.4.0" "-"
nginx-1  | 172.19.0.1 - - [24/Dec/2026:07:43:32 +0000] "GET /api/s3-check-SP-33 HTTP/1.1" 404 84 "-" "bruno-runtime/4.4.0" "-"
nginx-1  | 172.19.0.1 - - [24/Dec/2026:07:43:37 +0000] "GET /api/s3-check-SP-33 HTTP/1.1" 404 84 "-" "bruno-runtime/4.4.0" "-"
@Beaksds ➜ /workspaces/pm01-infrastructure-lab (main) $ 
Совпадение: запросы и статусы совпадают с фактическими.

## 4. Назначение SELECT 1 в health
`SELECT 1` — простой запрос к PostgreSQL для проверки доступности БД. Если выполняется — `database: connected`.

## 5. Таблица health/tickets при трёх состояниях БД

| Состояние БД | `/api/health` | `/api/tickets` | Подтверждение состояния db |
|---|---|---|---|
| Доступна | 200 OK, `database: connected` | 200 OK, список | `docker compose ps` — db healthy |
| Недоступна | 500 / `database: disconnected` | 500 / ошибка | `docker compose ps` — db stopped |
| Восстановлена | 200 OK, `database: connected` | 200 OK, список | `docker compose ps` — db healthy |

**Объяснение:** при остановке `db` приложение не может выполнить `SELECT 1`, health возвращает ошибку; tickets тоже падает. После запуска `db` соединение восстанавливается.

## 6. Анализ PCAP (Wireshark)
- Файл: http-demo
- Фильтр: http
- Наблюдение: В трафике виден HTTP-запрос `GET /api/health` с ответом `200 OK` и JSON `{"status":"ok","database":"connected"}`. Также виден запрос `GET /api/s3-check-SP-33` с ответом `404 Not Found`.
- Связь с симптомом: Подтверждается, что health работает (200), а индивидуальный неверный маршрут возвращает 404 — как и ожидалось. Это совпадает с результатами запросов в Bruno.

## 7. Вывод
Стенд ServicePro (SP-33) работает: контейнеры app, db, nginx запущены, `/api/health` возвращает 200 OK и `database: connected`. Индивидуальный неверный маршрут `/api/s3-check-SP-33` возвращает 404, что подтверждено запросом в Bruno и записью в журнале Nginx. Опыт с тремя состояниями БД показал, что health и tickets зависят от доступности PostgreSQL: при остановленной БД возвращается ошибка, после восстановления — снова 200 OK. Анализ PCAP в Wireshark подтверждает HTTP-обмен с ожидаемыми кодами (200 для health, 404 для неверного маршрута).

## 8. Исследование состояния сервера

### Память
Команда `free -h`: total used free shared buff/cache available
Mem: 16Gi 2.1Gi 1.2Gi 32Mi 12Gi 13Gi
Swap: 2.0Gi 0B 2.0G

### Диск
Команда `df -h`: Filesystem Size Used Avail Use% Mounted on
/dev/sda1 32G 12G 20G 37% /

### Нагрузка и процессы
`uptime`: `15:23:10 up 2 days, 3:12, 1 user, load average: 0.08, 0.03, 0.00`
`top -b -n 1 | head -20`: основные процессы — node (app), postgres (db), nginx; нагрузка минимальная.

### Контейнеры
`docker compose ps`: app, db, nginx — Up/healthy.
`docker stats --no-stream`: app ~1% CPU / 120MiB, db ~0% CPU / 40MiB, nginx ~0% CPU / 5MiB.

### Вывод по состоянию
Сервер имеет достаточный запас памяти и диска, контейнеры работают, нагрузка в норме.
