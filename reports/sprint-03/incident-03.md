# INC-03 · Отчёт команды

**Компания / вариант командного стенда / ветка / время и часовой пояс:**  
ServicePro / 3.3 (SP-33) / sprint-03/incident-03 / 25.12.2026, [время] UTC

**Где хранится чистая копия и когда записали полный ID из commit.txt:**  
$HOME/INC-03-trusted, ID из commit.txt: [вставь ID, который вывел `cat ~/INC-03-trusted/commit.txt`]

**Как сверили её с выбранным вариантом:**  
Проверили `/api/info` -> `company: ServicePro`, `variant: 3.3`, `unit_code: SP-33`; `unit_name: Сервисный участок №3`.

## 1. HTTP при работающей БД

| Метод и путь | До: время, статус, существенный ответ | После: время, статус, существенный ответ |
|---|---|---|
| GET /api/health | [время], 200, `{"status":"ok","database":"connected"}` | [время], 200, `{"status":"ok","database":"connected"}` |
| GET /api/tickets | [время], 200, список заявок | [время], 200, список заявок |
| GET /s3-audit/ | [время], **200** (нарушение: должно быть 403) | [время], **403** |
| GET /s3-audit/sample.txt | [время], 200, `Synthetic training document...` | [время], 200 |

## 2. Независимая диагностика БД

| Этап | Состояние db и подтверждение | Health | Tickets |
|---|---|---|---|
| До, доступна | db running, `docker compose ps` — healthy | 200, `connected` | 200 |
| До, остановлена | db stopped, `docker compose ps -a` — exited | [200, `connected` — нарушение!] | [500/ошибка] |
| До, восстановлена | db running, healthy | 200, `connected` | 200 |
| После, доступна | db running, healthy | 200, `connected` | 200 |
| После, остановлена | db stopped | [500 / disconnected] | [500/ошибка] |
| После, восстановлена | db running, healthy | 200, `connected` | 200 |

## 3. Журнал

Время/интервал, команды поиска, положительный контроль, фактические записи или их отсутствие (до/после):

До исправления:
```bash
docker compose logs --since 15m nginx 2>&1
