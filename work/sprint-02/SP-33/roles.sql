-- S2-02: Настройка ролей для ServicePro (SP-33)
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 's2_reader') THEN
        CREATE ROLE s2_reader NOLOGIN;
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 's2_editor') THEN
        CREATE ROLE s2_editor NOLOGIN;
    END IF;
END $$;

-- Даем доступ к схеме s2_sp
GRANT USAGE ON SCHEMA s2_sp TO s2_reader, s2_editor;

-- Настраиваем права на таблицу work_orders
GRANT SELECT ON s2_sp.work_orders TO s2_reader;
GRANT SELECT, INSERT, UPDATE ON s2_sp.work_orders TO s2_editor;

-- Явно отзываем права, которых не должно быть (для чистоты)
REVOKE INSERT, UPDATE, DELETE ON s2_sp.work_orders FROM s2_reader;
REVOKE DELETE ON s2_sp.work_orders FROM s2_editor;
