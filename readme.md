# Sloppy Lite

 💀

Создан для клиента CBT1 на основе [Soggy](https://github.com/LDAsuku/soggy).

![sloppy cat](static/sloppy_cat.png "sloppy cat")

## Чем отличается от оригинального Soggy

- **Локальный одиночный сервер.** По умолчанию Sloppy Lite слушает `127.0.0.1` и рассчитан на одного игрока. В [настройках оригинала](https://github.com/LDAsuku/soggy/blob/mistress/soggy.cfg) были указаны все сетевые интерфейсы и лимит в 16 подключений.
- **Сохранения.** Персонажи, предметы, команда и положение игрока сохраняются в `data/player.json`. Есть автосохранение и команда `save`.
- **Настройка игрока.** UID, ник, стартовые параметры и другие настройки можно изменить в `sloppy.cfg`.
- **Игровые настройки.** Добавлены обработка стамины и взаимодействий со статуями, а также команда `gameplay` для режима бога, стамины, перезарядки и лечения.
- **Команды.** Помимо перемещения по миру доступны `npc`, `spawn`, `gameplay` и `save`. Команды `elfie` и `se` из оригинала в этой версии не зарегистрированы.
- **Запуск на Windows.** В проекте есть готовый `sloppy.exe` и скрипты запуска и сборки. При запуске через `.bat` в браузере открывается картинка кота.
- **Ресурсы.** Папка `resources` находится в репозитории; игровой клиент по-прежнему нужен отдельно.

Это экспериментальная версия: отдельные механики и совместимость с реальным клиентом CBT1 ещё требуют проверки.

## Сборка на GNU/Linux

```sh
# установка зависимостей (Ubuntu)
sudo apt install build-essential cmake libprotobuf-dev protobuf-compiler liblua5.4-dev libabsl-dev

# установка зависимостей (Arch Linux)
sudo pacman -S --needed base-devel cmake protobuf lua abseil-cpp

# сборка
bash build-linux.sh
```

Сервер будет собран в `build/sloppy`. Необходимы компилятор C++17, Protobuf и Lua 5.4.

## Сборка на Microsoft Windows

Установи Visual Studio 2022 с компонентом **«Разработка классических приложений на C++»**, CMake и Git. Настрой [vcpkg](https://learn.microsoft.com/en-us/vcpkg/get_started/get-started) и укажи путь к нему в `VCPKG_ROOT`:

```powershell
git clone https://github.com/microsoft/vcpkg.git "$HOME\vcpkg"
& "$HOME\vcpkg\bootstrap-vcpkg.bat"
$env:VCPKG_ROOT = "$HOME\vcpkg"

# сборка
.\build-windows.cmd
```

Зависимости перечислены в `vcpkg.json`. Исполняемый файл будет собран в `build-windows\Release\sloppy.exe`.

## Запуск

На Windows запусти `Sloppy-Lite.bat` или `start-server.bat`. На Linux запусти сервер из папки проекта:

```sh
./build/sloppy
```

Файл `sloppy.cfg` и папки `resources` и `data` должны находиться в папке проекта. Введи `help` в консоли сервера, чтобы посмотреть доступные команды, или `stop`, чтобы остановить сервер.

При запуске на Windows в браузере по умолчанию откроется кот по адресу `http://127.0.0.1:12401/`. Порт и настройки игрока можно изменить в `sloppy.cfg`.

Если клиенту нужна локальная маршрутизация SDK/dispatch, используй `Sloppy-Lite-With-Routing.bat`. Он временно изменяет файл hosts в Windows и запускает локальный HTTPS-прокси. Для этого нужны права администратора, Python 3 и OpenSSL. Совместимость клиента с локальным TLS пока не подтверждена.

## Примечания

Сервер рассчитан на одного локального игрока. Игровой клиент в комплект не входит. Сделай резервную копию папки `data`, прежде чем заменять предыдущую установку или делиться сохранениями.

Windows-сборка проверена под Wine; сборка через Visual Studio и игра с реальным клиентом CBT1 пока не проверены.
