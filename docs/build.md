# Сборка Shadowrocket

## Валидация GitHub Actions *.yml

Установите `actionlint` командой `brew install actionlint` и запустите `actionlint` из корня репозитория.

## Локальная сборка `conf/`

`./tools/build-conf.sh`

Скрипты `tools/conf/sr_*.sh` запускаются последовательно, используют шаблон `source/General.txt` из рабочей копии и перезаписывают одноимённые профили в `conf/`.

Нужны `curl`, `awk` и GNU `sed`. На macOS установите GNU sed командой `brew install gnu-sed`. Скрипт сам ставит его каталог `gnubin` первым в `PATH`.

## Локальная сборка `rules/`, `scripts/` и `modules/`

```bash
./tools/build-rules.sh
./tools/build-scripts.sh
./tools/build-modules.sh
```

Composite action `.github/actions/build-shadowrocket-files` вызывает эти раннеры по отдельным шагам, а затем `./tools/build-conf.sh`.

Каждый раннер запускает генераторы из `tools/rules/`, `tools/scripts/` или `tools/modules/` последовательно, отдельным процессом `bash -e`, и перезаписывает одноимённые файлы в соответствующем каталоге. Тексты генераторов перенесены дословно из шагов `.github/workflows/run.yml` исходного репозитория. Единственное отличие: в `tools/modules/YT-Premium-V1-RU.sh` даты последних изменений передаются через переменные скрипта, а не через `$GITHUB_ENV`. Подробности см. в [YT-Premium-V1-RU.md](../tools/modules/YT-Premium-V1-RU.md).

Генераторы рассчитаны на GNU-утилиты из `ubuntu-latest`. Нужны `curl`, `dig`, `jq`, `python3`, GNU `sed`, `grep` с ключом `-P` и `awk` с функцией `strftime`. На macOS установите недостающие утилиты командой `brew install gnu-sed grep gawk jq`. Раннеры сами ставят их каталоги `gnubin` первыми в `PATH`.

## Полная локальная сборка

`./tools/build.sh`

Скрипт запускает четыре раннера в том же порядке, что и composite action, и останавливается на первой ошибке. Он перезаписывает файлы в `rules/`, `scripts/`, `modules/` и `conf/`. Чтобы отключить замер времени сборки профилей, запустите его как `BUILD_TIMING=false ./tools/build.sh`.

## Полная сборка через GitHub Actions

`./tools/build-on-github.sh`

Нужны `git`, `gh`, `rsync` и `realpath`. Выполните вход в GitHub CLI командой `gh auth login`.

Для запуска `build-artifacts.yml` используйте версию GitHub CLI, в которой `gh workflow run` возвращает URL запуска. [Справка GitHub CLI](https://cli.github.com/manual/gh_workflow_run).

Перед запуском проверьте состояние репозитория.

- Завершите текущие операции Git, например слияние или `rebase`.
- Убедитесь, что в индексе и рабочей копии нет изменений и неотслеживаемых файлов. Файлы, которые Git игнорирует, допустимы.
- Убедитесь, что SHA локального `HEAD` совпадает с SHA текущей ветки на сервере `origin`.

После сборки скрипт проверяет её SHA и копирует файлы из артефакта `shadowrocket-files` в `conf/`, `modules/`, `rules/` и `scripts/`.<br>
Если файлы изменились, скрипт коммитит только артефакты. Коммит остаётся локальным.

Скрипт копирует файлы без удаления. Если сборка удалит файл, `build-and-publish.yml` закоммитит удаление, а `build-on-github.sh` оставит локальную копию на месте.

## Особенности сборки

**Абсолютные ссылки**

Исходный репозиторий `misha-tgshv/shadowrocket-configuration-file`.

- Генераторы `sr_ru_mini.conf`, `domains_community.list` и `domain_ips.list` при любой сборке скачивают `source/community.list` и `source/domains.list` из ветки `main` исходного репозитория, а не берут их из рабочей копии.
- В профилях `conf/` адрес `update-url` и правила `RULE-SET` со списками из `rules/` указывают на ветку `main` исходного репозитория. Локальные правки `rules/` профили не используют, пока они не попадут в эту ветку.

**Файлы, которые не меняются при сборке**

- `rules/domains_discord.list`
- `rules/domains_youtube.list`
- `rules/voice_ports.list`

## Известные проблемы

См. [build-issues.md](build-issues.md).
