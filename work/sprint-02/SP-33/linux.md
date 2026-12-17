# S2-01 · linux.md

Вариант / код: 3.3 / SP-33

### Матрица

Ресурс, владелец, группа, права каталога и файла:
- Каталог: `/opt/pm01-s2` — владелец `root`, группа `s2readers`, права `750`.
- Файл: `/opt/pm01-s2/status.txt` — владелец `root`, группа `s2readers`, права `640`.

Этап проверки (исходно):

| Субъект | Чтение файла | Запись файла | Вход в каталог |
| :--- | :--- | :--- | :--- |
| Оператор | разрешено / разрешено | запрещено / запрещено | разрешено / разрешено |
| Гость | отказ / отказ (Permission denied) | отказ / отказ | отказ / отказ |

Этап проверки (с ACL):

| Субъект | Чтение файла | Запись файла | Вход в каталог |
| :--- | :--- | :--- | :--- |
| Оператор | разрешено / разрешено | запрещено / запрещено | разрешено / разрешено |
| Гость | разрешено / разрешено | отказ / отказ | разрешено / разрешено |

### Команды
```bash
sudo groupadd -f s2readers
sudo useradd -m -s /bin/bash s2operator
sudo useradd -m -s /bin/bash s2guest
sudo usermod -aG s2readers s2operator
sudo mkdir -p /opt/pm01-s2
sudo chown root:s2readers /opt/pm01-s2
sudo chmod 750 /opt/pm01-s2
echo "unit=SP-33" | sudo tee /opt/pm01-s2/status.txt
sudo chown root:s2readers /opt/pm01-s2/status.txt
sudo chmod 640 /opt/pm01-s2/status.txt
