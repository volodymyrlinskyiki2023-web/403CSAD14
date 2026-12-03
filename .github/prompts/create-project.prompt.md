---
agent: build-engineer
description: "Викликає skill project-scaffold і створює початковий Python Hello World-проєкт."
---

# /create-project

Параметри: `language=${input:language:Python}`, `project_name=${input:project_name:hello}`.

## Передумови
- Виконано `/git-init` (є `.gitignore`).
- Доступний Python 3.9+.

## Дії
1. Прочитати skill [project-scaffold](../skills/project-scaffold/SKILL.md).
2. Створити каталоги `src/`, `tests/`, `docs/`.
3. Створити `src/hello.py`, `src/add.py`, `run.sh`, `run.bat` за еталоном зі skill.
   Існуючі файли не перезаписувати (`SKIP`).
4. Створити або доповнити `README.md` (розділи: опис, варіант, запуск агента,
   запуск проєкту).
5. Виконати перевірки skill.

## Очікувані файли
`src/hello.py`, `src/add.py`, `run.sh`, `run.bat`, `README.md`.

## Команди перевірки
```
python3 src/hello.py        # Windows: python src\hello.py  -> Hello, World!
sh run.sh                   # Windows: run.bat              -> Hello, World!
```

## Повідомлення про помилку
- `ERROR: create-project: Python не знайдено`
- `ERROR: create-project: очікувався вивід "Hello, World!", отримано "<...>"`

## Повторний запуск
Безпечний: файли, що вже існують і проходять перевірку, пропускаються.
