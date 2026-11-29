# CONTRIBUTING.md

Перед подготовкой pull request ознакомьтесь с данным документом — описывается сборка shadowrocket конфигураций локально.

Запускайте команды из корня репозитория.

### Локальная сборка shadowrocket конфигураций

```bash
./tools/build-shadowrocket-conf.sh
```

Обновляет только папку `conf/`.

### Полная сборка

```bash
./tools/build-artifacts.sh
```

Обновляет `conf/`, `rules/`, `modules/` и `scripts/`.

Запускает сборку в GitHub Actions, результаты фиксирует в текущую папку с проектом.

## Дополнительная информация

Подробная инструкция [docs/build.md](docs/build.md) — описаны условия запуска, проверка workflow и т.д.

Если при сборке возникла ошибка, сверяйтесь со списком известных проблем [docs/build-issues.md](docs/build-issues.md).
