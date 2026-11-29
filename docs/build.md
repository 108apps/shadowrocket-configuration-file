# Сборка Shadowrocket

## Валидация GitHub Actions *.yml

Установите `actionlint` командой `brew install actionlint` и запустите `actionlint` из корня репозитория.

## Локальная сборка `conf/`

`./tools/build-shadowrocket-conf.sh`

Скрипты `tools/profiles/sr_*.sh` запускаются последовательно, используют шаблон `source/General.txt` из рабочей копии и перезаписывают одноимённые профили в `conf/`.

## Локальная сборка `rules/`, `scripts/` и `modules/`

```bash
./tools/build-shadowrocket-rules.sh
./tools/build-shadowrocket-scripts.sh
./tools/build-shadowrocket-modules.sh
```

Composite action `.github/actions/build-shadowrocket-files` вызывает эти раннеры по отдельным шагам, а затем `./tools/build-shadowrocket-conf.sh`.

## Полная локальная сборка

`./tools/build-shadowrocket-files.sh`

Скрипт запускает четыре раннера в том же порядке, что и composite action, и останавливается на первой ошибке. Он перезаписывает файлы в `rules/`, `scripts/`, `modules/` и `conf/`. Чтобы отключить замер времени сборки профилей, запустите его как `BUILD_TIMING=false ./tools/build-shadowrocket-files.sh`.

Каждый раннер запускает генераторы из `tools/rules/`, `tools/scripts/` или `tools/modules/` последовательно, отдельным процессом `bash -e`, и перезаписывает одноимённые файлы в соответствующем каталоге. Тексты генераторов перенесены из composite action дословно. Единственное отличие: в `tools/modules/YT-Premium-V1-RU.sh` даты последних изменений передаются через переменные скрипта, а не через `$GITHUB_ENV`. Подробности см. в [YT-Premium-V1-RU.md](../tools/modules/YT-Premium-V1-RU.md).

Генераторы рассчитаны на GNU-утилиты из `ubuntu-latest`. Нужны `curl`, `dig`, `jq`, `python3`, GNU `sed`, `grep` с ключом `-P` и `awk` с функцией `strftime`. На macOS установите недостающие утилиты командой `brew install gnu-sed grep gawk jq`. Раннеры сами ставят их каталоги `gnubin` первыми в `PATH`.

## Полная сборка через GitHub Actions

`./tools/build-artifacts.sh`

Для запуска `build-artifacts.yml` используйте версию GitHub CLI, в которой `gh workflow run` возвращает URL запуска. [Справка GitHub CLI](https://cli.github.com/manual/gh_workflow_run).

Перед запуском проверьте состояние репозитория.

- Завершите текущие операции Git, например слияние или `rebase`.
- Убедитесь, что в индексе и рабочей копии нет изменений и неотслеживаемых файлов. Файлы, которые Git игнорирует, допустимы.
- Убедитесь, что SHA локального `HEAD` совпадает с SHA текущей ветки на сервере `origin`.

После сборки скрипт проверяет её SHA и копирует файлы из артефакта `shadowrocket-files` в `conf/`, `modules/`, `rules/` и `scripts/`.<br>
Если файлы изменились, скрипт коммитит только артефакты. Коммит остаётся локальным.

## Особенности сборки

**Абсолютные ссылки**

Исходный репозиторий `misha-tgshv/shadowrocket-configuration-file`.

- При локальной сборке и в CI генерация `sr_ru_mini.conf` скачивает `source/community.list` из ветки `main` исходного репозитория.
- Для `domains_community.list` и `domain_ips.list` локальная сборка и CI скачивают соответственно `source/community.list` и `source/domains.list` из ветки `main` исходного репозитория, а не берут их из рабочей копии.

**Файлы, которые не меняются при сборке**

- `rules/domains_discord.list`
- `rules/domains_youtube.list`
- `rules/voice_ports.list`

## Известные проблемы

См. [build-issues.md](build-issues.md).
