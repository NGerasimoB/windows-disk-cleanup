# Windows Disk Cleanup

**Анализ занятого места в Windows и выборочная очистка с проверкой файлов перед удалением.**

Codex · Windows · PowerShell · 2026.12.13 · [English](README.en.md)

[Возможности](#features) · [Установка](#install) · [Команды](#commands) · [Вопросы](#faq)

<a name="features"></a>

## Что делает Windows Disk Cleanup

```text
$windows-disk-cleanup Найди самые тяжёлые папки в Загрузках. Ничего не удаляй.
```

Размеры и кандидаты на очистку с обоснованием.

## Зачем это нужно

Папка на 10 ГБ может оказаться рабочим проектом, а не мусором. Сначала видно, что занимает место, затем можно выбрать конкретные файлы и перед удалением проверить, не изменились ли они со времени замера.

## Как это работает

1. Укажи диск или папку и выполни замер.
2. Раздели кандидатов по условиям очистки.
3. После отдельной команды сверь список и измерь остаток.

<a name="install"></a>

## Установка

Скопируй в Codex:

```text
Установи из https://github.com/NGerasimoB/windows-disk-cleanup, ветка main:
. → $CODEX_HOME/skills/windows-disk-cleanup
Копируй папки целиком с ресурсами, без .git. Точка означает корень.
По умолчанию CODEX_HOME = ~/.codex. Сохрани мои правки.
Проверь зависимости и доступность навыков. Сообщи, чего не хватает.
Не запускай рабочие задачи при установке.
```

<details>
<summary><strong>Системные требования и зависимости</strong></summary>

Codex · Windows

Windows и PowerShell. Для проверки списка используется встроенный скрипт `scripts/Inventory.ps1`. Начни с оценки без удаления.

</details>

<details>
<summary><strong>Ручная установка и настройка</strong></summary>

1. Скачай и распакуй [ZIP](https://github.com/NGerasimoB/windows-disk-cleanup/archive/refs/heads/main.zip) или выполни `git clone --depth 1 https://github.com/NGerasimoB/windows-disk-cleanup.git`.
2. От корня скачанного проекта скопируй содержимое корня (`.`) без `.git` в указанную папку. По умолчанию `$CODEX_HOME` указывает на `~/.codex`, на Windows `%USERPROFILE%\.codex`.

| Источник | Путь после установки |
|---|---|
| [.](./SKILL.md) | `$CODEX_HOME/skills/windows-disk-cleanup/SKILL.md` |

</details>

<details>
<summary><strong>Проверка, обновление и удаление</strong></summary>

- В новом чате Codex набери `$` и выбери установленный навык, например `$windows-disk-cleanup`. Попроси описать входные данные без запуска задачи.
- Для обновления скачай свежую версию и замени только выбранную папку, сохранив свои правки.
- Для удаления убери только папку навыка из `skills` и открой новый чат.

</details>

<a name="commands"></a>

## Готовые команды

| Запрос | Результат |
| :--- | :--- |
| `$windows-disk-cleanup Покажи отдельно кэши открытых приложений` | Что можно рассмотреть после их закрытия |
| `$windows-disk-cleanup Сверь сохранённый список с текущими файлами без удаления` | Изменившиеся и отсутствующие позиции |

<a name="faq"></a>

## FAQ

<details>
<summary><strong>Анализ сразу удалит файлы?</strong></summary>

Нет. Измерение и удаление выполняются по разным поручениям.

</details>

<details>
<summary><strong>Почему оценка и освобождённое место могут различаться?</strong></summary>

Файлы могут измениться или оказаться занятыми. Итог определяет повторный замер.

</details>

<details>
<summary><strong>История изменений</strong></summary>

2026.12.13 · Первая публикация этой сборки для Codex. Подготовка: NGerasimoB.

</details>

<details>
<summary><strong>Техническая документация</strong></summary>

- [windows-disk-cleanup](./SKILL.md)
- [Inventory.ps1](scripts/Inventory.ps1)

</details>

<details>
<summary><strong>Лицензия и источники</strong></summary>

Отдельная лицензия на этот комплект не указана.

</details>

---

Автор сборки: [NGerasimoB](https://github.com/NGerasimoB) · [Другие навыки автора](https://github.com/NGerasimoB?tab=repositories)
