# ReStrike для Pterodactyl

Egg устанавливает сервер ReStrike 1.0.2 для Linux amd64. Образ Ubuntu 26.04 LTS содержит glibc 2.43. Версия образа и версия игрового сервера независимы.

## Установка

1. Убедитесь, что [образ в GHCR](https://github.com/users/WessTorn/packages/container/package/rs16-game-ubuntu) опубликован и доступен узлу Wings. При первой публикации пакет по умолчанию приватный. Для анонимного скачивания откройте доступ в настройках пакета.
2. Импортируйте [egg-restrike-1.0.2.json](egg-restrike-1.0.2.json) в Pterodactyl. По умолчанию он использует `ghcr.io/wesstorn/rs16-game-ubuntu:latest`. Для фиксированной версии замените `latest` на номер опубликованного образа, например `0.1.0`.
3. Создайте отдельный сервер с основным UDP-портом. Режим `RS_ASSETS=steamcmd` загружает игровые файлы при установке в пустую директорию. Для ручной установки выберите `manual` и загрузите папки `cstrike` и `valve` рядом с `cs-server`.
4. Запустите сервер. Пароль для подключения находится в `join-password.txt`.

Для существующего сервера обновите egg, выберите новый образ в Startup и перезапустите сервер. Если уже установлены `cs-server` и `start-restrike.sh`, переустановка для смены образа не нужна.

## Публикация образа через GitHub

В разделе **Releases → Draft a new release** создайте новый тег вида `v0.1.0` на нужном коммите и опубликуйте релиз. [Workflow](.github/workflows/docker-publish.yml) запускается при создании тега `vX.Y.Z`. Для тестовых версий используйте суффикс вроде `-rc.1`, такие теги пропускаются.

GitHub Actions собирает образ, проверяет glibc и запуск через `STARTUP`, затем публикует его в GHCR с номером версии без `v`. В метаданные попадают автор, репозиторий, версия, коммит и время сборки. Cosign подписывает образ по SHA256 через GitHub OIDC и проверяет подпись. Только после проверки старший стабильный тег обновляет `latest`.

Для публикации используется встроенный `GITHUB_TOKEN`. Ссылка на подписанный образ с SHA256 доступна в сводке запуска Actions.

### Проверка подписи

Для версии `0.1.0` выполните с установленным Cosign 3

```sh
cosign verify ghcr.io/wesstorn/rs16-game-ubuntu:0.1.0 \
  --certificate-identity https://github.com/WessTorn/rs16-pterodactyl-egg/.github/workflows/docker-publish.yml@refs/tags/v0.1.0 \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com
```

[Локальная сборка образа](game-ubuntu/README.md)
