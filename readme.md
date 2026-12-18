# Sloppy Lite

Экспериментальный серверный эмулятор для одного игрока и одной аниме-игры, название которой я забыл 💀

Создан для клиента CBT1 на основе [Soggy](https://github.com/LDAsuku/soggy).

![sloppy cat](static/sloppy_cat.png "sloppy cat")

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
