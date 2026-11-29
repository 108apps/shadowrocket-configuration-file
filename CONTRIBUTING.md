# CONTRIBUTING.md

Перед подготовкой pull request ознакомьтесь с данным документом — описывается локальная сборка Shadowrocket-файлов.

Запускайте команды из корня репозитория.

## Где вносить изменения

Логика сборки находится в `tools/`.<br>

- `tools/conf/` — генераторы профилей для `conf/`.
- `tools/rules/`, `tools/scripts/`, `tools/modules/` — генераторы файлов для `rules/`, `scripts/` и `modules/`.
- `tools/lib/common.sh` — общие функции раннеров.
- `source/General.txt` — общий шаблон профилей.

> Каталоги `conf/`, `rules/`, `modules/` и `scripts/` генерируются сборкой.
> 
> Не редактируйте их вручную!
> Кроме файлов, которые сборка не меняет:<br>
>   `rules/domains_discord.list`, `rules/domains_youtube.list` и `rules/voice_ports.list`.

## Сборка

### Частичная локальная сборка

```bash
./tools/build-rules.sh
```

```bash
./tools/build-scripts.sh
```

```bash
./tools/build-modules.sh
```

```bash
./tools/build-conf.sh # <<<
```

Обновляют соответственно `rules/`, `scripts/`, `modules/` и `conf/`. Необходимые утилиты перечислены в [docs/build.md](docs/build.md).

### Полная локальная сборка

```bash
./tools/build.sh
```

Запускает четыре раннера в том же порядке, что и CI, и обновляет `conf/`, `rules/`, `modules/` и `scripts/`.

### Полная сборка в GitHub Actions

Позволяет протестировать локальные изменения через GitHub Actions linux runner.

```bash
./tools/build-on-github.sh
```

Запускает workflow `build-artifacts.yml` для текущей ветки и копирует результат в `conf/`, `rules/`, `modules/` и `scripts/`.<br>
Если файлы изменились, создаёт локальный коммит только с артефактами. Push не выполняется.

Перед запуском рабочая копия должна быть чистой, а локальная ветка — совпадать с веткой на `origin`.

## Проверки

- После изменения скриптов в `tools/` проверьте их командами `bash -n` и `shellcheck`.
- После изменения `.github/*.yml` запустите `actionlint`.

## Дополнительная информация

Подробная инструкция — [docs/build.md](docs/build.md): условия запуска, необходимые утилиты, особенности сборки.

Если при сборке возникла ошибка, сверьтесь со списком известных проблем в [docs/build-issues.md](docs/build-issues.md).
