# cheetOS

Личный проект: своя графическая оболочка поверх Linux в духе macOS 26 Tahoe
для ноутбука на AMD A8-7410. Репозиторий: [chi2l3s/cheetOS](https://github.com/chi2l3s/cheetOS).

## Сборка Live ISO

В подготовленной x86_64 Arch Linux ВМ запустите из корня репозитория:

```bash
sudo bash scripts/build-iso.sh
```

Образ, SHA-256 и список установленных пакетов появятся в новом каталоге `out/`.
Подготовка ВМ, версии инструментов и проверка UEFI описаны в [инструкции](iso/README.md).

## Как запустить агента
1. Подготовьте на ПК виртуальную машину с Arch Linux: ISO собирается только в Linux.
2. Распакуйте архив внутри неё в пустую папку.
3. Откройте в этой папке агента, который умеет выполнять команды и работать с git.
4. Отправьте ему текст из [START_PROMPT.md](START_PROMPT.md).
5. Когда попросит, выполните `gh auth login`. Токен в чат не вставляйте.

## Что делаете вы
- Проверяете каждый этап по разделу «Приёмка пользователем» в [docs/stages/](docs/stages/README.md).
- Собственные записи macOS не требуются: эталоны собираются из публичных источников
  по [реестру](docs/spec/references.md). Если локальные записи появятся, они хранятся
  в `reference/` и не попадают в GitHub.
- Запускаете проверки на целевом ноутбуке, если у агента нет к нему доступа.

## Карта документов
| Что нужно | Файл |
|---|---|
| Правила агента, точка входа | [AGENTS.md](AGENTS.md) |
| Техническое задание | [docs/TZ.md](docs/TZ.md) |
| Архитектура | [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) |
| Правила по действиям | [docs/rules/](docs/rules/README.md) |
| Этапы и приёмка | [docs/stages/](docs/stages/README.md) |
| Где проект сейчас | [docs/STATUS.md](docs/STATUS.md) |
| Текущие задачи | [docs/TASKS.md](docs/TASKS.md) |
| Принятые решения | [docs/DECISIONS.md](docs/DECISIONS.md) |
| Подготовка этапа 0 и блокировки | [docs/spec/stage-0.md](docs/spec/stage-0.md) |
| Какие эталоны нужно снять | [docs/spec/references.md](docs/spec/references.md) |
| План проверок этапа 1 до его начала | [docs/spec/stage-1-plan.md](docs/spec/stage-1-plan.md) |
