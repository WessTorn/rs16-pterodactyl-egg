# Локальная сборка ReStrike для Linux amd64

В корне репозитория выполните

```sh
docker build --platform linux/amd64 -t rs16-game-ubuntu:local ./game-ubuntu
docker run --rm rs16-game-ubuntu:local getconf GNU_LIBC_VERSION
```

Ожидаемый вывод — `glibc 2.43`.

Игровые ресурсы, `cs-server` и `start-restrike.sh` устанавливает egg в отдельном контейнере. При запуске Wings монтирует их в `/home/container` и передаёт команду через `STARTUP`.

[Установка и публикация в GHCR](../README.md)
