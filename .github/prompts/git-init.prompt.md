---
agent: build-engineer
description: "Перевіряє Git-репозиторій, створює або доповнює .gitignore і .gitattributes, показує стан Git."
---

# /git-init

## Передумови
- Встановлено `git` (`git --version`).
- Поточний каталог — корінь проєкту.

## Дії
1. Виконати `git rev-parse --is-inside-work-tree`.
   - Якщо репозиторію немає — виконати `git init -b develop` (тільки ініціалізація,
     нічого не видаляти).
2. Створити `.gitignore`, якщо його немає, або **дописати відсутні** рядки
   (без дублювання):
   ```
   # Python
   .venv/
   venv/
   __pycache__/
   *.pyc
   .pytest_cache/
   # Результати складання
   dist/
   build/
   # Секрети та IDE
   .env
   *.log
   .vscode/
   .idea/
   ```
3. Створити `.gitattributes`, якщо немає:
   ```
   * text=auto
   *.sh  text eol=lf
   *.bat text eol=crlf
   ```
4. Показати `git status --short` і `git branch --show-current`.

## Очікувані файли
`.gitignore`, `.gitattributes`.

## Команди перевірки
```
git rev-parse --is-inside-work-tree   # true
git check-ignore -v .venv dist        # обидва ігноруються
git status --short
```

## Повідомлення про помилку
- `ERROR: git-init: git не встановлено` — встановити Git і повторити.
- `ERROR: git-init: .gitignore не містить .venv/ або dist/` — дописати рядки.

## Повторний запуск
Безпечний: існуючий репозиторій не переініціалізується, рядки `.gitignore`
не дублюються. Коміти не створюються — агент лише пропонує команду `git add`/`git commit`.
