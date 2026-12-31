# Локальная сборка ReStrike для Linux amd64

В корне репозитория выполните

```sh
docker build --platform linux/amd64 -t rs16-game-ubuntu:local ./game-ubuntu
docker run --rm rs16-game-ubuntu:local getconf GNU_LIBC_VERSION
```

Ожидаемый вывод — `glibc 2.43`.

Установщик egg размещает `cs-server` и игровые ресурсы в каталоге сервера. При каждой установке и переустановке SteamCMD скачивает App 90 во временный каталог. По умолчанию используется ветка `steam_legacy`. В папки `cstrike/` и `valve/` добавляются только недостающие файлы. Существующие карты, конфиги и плагины сохраняются. Исполняемый файл `cs-server` заменяется версией из egg. Wings монтирует каталог в `/home/container` и передаёт прямую команду запуска через `STARTUP`.

При первой установке egg создаёт `cstrike/server.cfg` с открытым входом. В нём настраиваются `hostname`, `sv_password`, `rcon_password`, `sv_airaccelerate` и режим KZ. При переустановке существующий конфиг сохраняется.

При переходе на новую версию обновите образ, egg и команду Startup существующего сервера. Если нужен закрытый сервер, задайте `sv_password` в `cstrike/server.cfg` до запуска. Старый файл с паролем больше не используется.
