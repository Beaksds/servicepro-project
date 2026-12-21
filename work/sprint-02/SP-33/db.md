# S2-02 · db.md

Вариант / код: 3.3 / SP-33
Объект: `s2_sp.work_orders`

### Матрица ролей

| Операция | s2_reader | s2_editor |
|---|---|---|
| SELECT | ожидаю разрешено / получил разрешено | ожидаю разрешено / получил разрешено |
| INSERT | ожидаю отказ / получил отказ (permission denied) | ожидаю разрешено / получил разрешено |
| UPDATE | ожидаю отказ / получил отказ (permission denied) | ожидаю разрешено / получил разрешено |
| DELETE | ожидаю отказ / получил отказ (permission denied) | ожидаю отказ / получил отказ (permission denied) |

### Настройка

Ссылка на `roles.sql`: [ссылка на файл в репозитории]
Схема: `s2_sp`, таблица: `work_orders`.
Роли: `s2_reader` и `s2_editor` (NOLOGIN, NOSUPERUSER).

### Проверка

```sql
-- s2_reader: SELECT (разрешено)
SET ROLE s2_reader;
SELECT * FROM s2_sp.work_orders;
RESET ROLE;

-- s2_reader: INSERT (отказ)
BEGIN;
SET LOCAL ROLE s2_reader;
INSERT INTO s2_sp.work_orders (id, unit_code, equipment, work_type, status) VALUES (99, 'SP-33', 'Test', 'Test', 'open');
ROLLBACK;

-- s2_reader: UPDATE (отказ)
BEGIN;
SET LOCAL ROLE s2_reader;
UPDATE s2_sp.work_orders SET status = 'closed' WHERE id = 1;
ROLLBACK;

-- s2_reader: DELETE (отказ)
BEGIN;
SET LOCAL ROLE s2_reader;
DELETE FROM s2_sp.work_orders WHERE id = 1;
ROLLBACK;

-- s2_editor: SELECT (разрешено)
SET ROLE s2_editor;
SELECT * FROM s2_sp.work_orders;
RESET ROLE;

-- s2_editor: INSERT (разрешено) + ROLLBACK
BEGIN;
SET LOCAL ROLE s2_editor;
INSERT INTO s2_sp.work_orders (id, unit_code, equipment, work_type, status) VALUES (99, 'SP-33', 'Test', 'Test', 'open');
SELECT * FROM s2_sp.work_orders WHERE id = 99;
ROLLBACK;

-- s2_editor: UPDATE (разрешено) + ROLLBACK
BEGIN;
SET LOCAL ROLE s2_editor;
UPDATE s2_sp.work_orders SET status = 'closed' WHERE id = 1;
SELECT * FROM s2_sp.work_orders WHERE id = 1;
ROLLBACK;

-- s2_editor: DELETE (отказ)
BEGIN;
SET LOCAL ROLE s2_editor;
DELETE FROM s2_sp.work_orders WHERE id = 1;
ROLLBACK;
