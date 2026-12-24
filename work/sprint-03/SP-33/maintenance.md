- Версия curl: curl 8.5.0
- CVE: CVE-2025-5025
- Источник: https://curl.se/docs/CVE-2025-5025.html
- Затронутые версии: curl 8.5.0 — 8.13.0
- Не затронуты: < 8.5.0 и >= 8.14.0
- Описание уязвимости: отсутствие проверки pinning сертификата для QUIC/HTTP/3 при TLS-бэкенде wolfSSL (CWE-295, Medium).
- Действие: обновление до 8.14.0 в учебном Codespace недоступно через apt (версия 8.5.0 из базового репозитория). Выполнена симуляция обслуживания: зафиксирована версия, определена CVE, описаны рекомендации (обновление до 8.14.0 / патч / избегать HTTP/3 с wolfSSL). В реальной среде требовалось бы обновление curl до 8.14.0.
- Результат: curl --version — 8.5.0 (до и после симуляции); curl -i http://127.0.0.1:8080/api/health — 200 OK.

Проверка изменённой копии по исходному эталону (FAILED):
@Beaksds ➜ /tmp/s3-02-copy $ cp /workspaces/servicepro-project/work/sprint-03/SP-33/checksums.sha256 /tmp/s3-02-copy/
cd /tmp/s3-02-copy
sha256sum -c checksums.sha256
nginx/default.conf: FAILED
compose.yaml: OK
app/server.mjs: OK
sha256sum: WARNING: 1 computed checksum did NOT match

Проверка по второму учебному списку (OK):
@Beaksds ➜ /workspaces/pm01-infrastructure-lab (main) $ sha256sum -c /workspaces/servicepro-project/work/sprint-03/SP-33/checksums.sha256
nginx/default.conf: OK
compose.yaml: OK
app/server.mjs: OK
@Beaksds ➜ /workspaces/pm01-infrastructure-lab (main) $ 

Diff между списками:
@Beaksds ➜ /workspaces/servicepro-project (sprint-03/base) $ diff -u /workspaces/servicepro-project/work/sprint-03/SP-33/checksums.sha256 /workspaces/servicepro-project/work/sprint-03/SP-33/checksums-copy.sha256
--- /workspaces/servicepro-project/work/sprint-03/SP-33/checksums.sha256        2026-12-24 13:15:42.147081749 +0000
+++ /workspaces/servicepro-project/work/sprint-03/SP-33/checksums-copy.sha256   2026-12-24 13:16:37.094079898 +0000
@@ -1,3 +1,3 @@
-6d4878af6c8c78359a23bed7c3f2f411cf42b89e9b057cbdbb8580c2c03835ca  nginx/default.conf
+20909a874126e3d6a711c609103361aa64c6504456e93b85b6ff21a0bea50bbb  nginx/default.conf
 3c0c357ce4254a2668ccd20acf9c173d9a927e2b3daa80a13d87a604a1da92f0  compose.yaml
 abeac1174e051ae7de4737973384922e89d0a4548ff854c53e7bed8107dddd5a  app/server.mjs
@Beaksds ➜ /workspaces/servicepro-project (sprint-03/base) $ 
