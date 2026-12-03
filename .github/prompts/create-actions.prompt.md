---
agent: build-engineer
description: "Викликає skill github-actions і створює .github/workflows/ci.yml для Windows, Linux і macOS."
---

# /create-actions

## Передумови
- Існують `ci.sh` і `ci.bat`, локальна збірка проходить (виконано `/create-build`).

## Дії
1. Прочитати skill [github-actions](../skills/github-actions/SKILL.md).
2. Створити `.github/workflows/ci.yml`:
   - `on: push / pull_request` для `develop`, `master`;
   - одна job, matrix `ubuntu-latest`, `windows-latest`, `macos-latest`;
   - кроки: checkout, setup-python, запуск `bash ci.sh` або `ci.bat`, upload-artifact `dist/`.
3. Якщо файл вже існує — порівняти з вимогами і доповнити, не дублюючи jobs.
4. Виконати перевірки skill.

## Очікувані файли
`.github/workflows/ci.yml`.

## Команди перевірки
```
grep -E "ubuntu-latest|windows-latest|macos-latest" .github/workflows/ci.yml
grep -E "ci\.sh|ci\.bat" .github/workflows/ci.yml
grep -Ei "secrets\.|password|token:" .github/workflows/ci.yml   # нічого не знайдено
```

## Повідомлення про помилку
- `ERROR: create-actions: ci.sh/ci.bat відсутні — спочатку виконайте /create-build`
- `ERROR: create-actions: у matrix бракує ОС <назва>`

## Повторний запуск
Безпечний: існуючий workflow не дублюється; агент не виконує `git push`, а лише
пропонує команди для публікації.
