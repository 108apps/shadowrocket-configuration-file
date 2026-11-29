# CONTRIBUTING.md

Перед подготовкой pull request ознакомьтесь с данным документом — описывается сборка shadowrocket конфигураций локально.

Запускайте команды из корня репозитория.

### Локальная сборка shadowrocket конфигураций

```bash
./tools/build-conf.sh
```

Обновляет только папку `conf/`.

### Полная локальная сборка

```bash
./tools/build.sh
```

Обновляет `conf/`, `rules/`, `modules/` и `scripts/` на вашем компьютере. Необходимые утилиты перечислены в [docs/build.md](docs/build.md).

### Полная сборка в GitHub Actions

```bash
./tools/build-on-github.sh
```

Обновляет `conf/`, `rules/`, `modules/` и `scripts/`.

Запускает сборку в GitHub Actions, результаты фиксирует в текущую папку с проектом.

## Дополнительная информация

Подробная инструкция [docs/build.md](docs/build.md) — описаны условия запуска, проверка workflow и т.д.

Если при сборке возникла ошибка, сверяйтесь со списком известных проблем [docs/build-issues.md](docs/build-issues.md).
