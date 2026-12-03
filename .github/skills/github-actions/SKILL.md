---
name: github-actions
description: "Створення .github/workflows/ci.yml: одна job з matrix (ubuntu-latest, windows-latest, macos-latest), яка викликає лише ci.sh/ci.bat і зберігає dist/ як artifact."
---

# Skill: github-actions

## Коли застосовувати
- Існують робочі `ci.sh` і `ci.bat` (skill build-and-test виконано).
- Викликається командою `/create-actions` або оркестратором `/init` (крок 4).

## Вхідні дані
| Вхід       | Опис |
|------------|------|
| `ci.sh`    | скрипт складання і тестів для Linux/macOS |
| `ci.bat`   | скрипт складання і тестів для Windows |
| branches   | `develop`, `master` |
| python     | `3.12` |

## Результат
Файл `.github/workflows/ci.yml`:
- тригери: `push` і `pull_request` у гілки `develop`, `master`;
- одна job `build-and-test` з `strategy.matrix.os: [ubuntu-latest, windows-latest, macos-latest]`,
  `fail-fast: false`;
- кроки: checkout → setup-python → **build & test (тільки виклик `ci.sh` / `ci.bat`)**
  → upload-artifact `hello-<os>` з каталогу `dist/`;
- `permissions: contents: read`; жодних секретів.

**Важливо:** workflow не містить команд `pip`, `pytest`, `cp` тощо — уся логіка
складання знаходиться у `ci.sh`/`ci.bat`.

## Перевірки
1. Файл `.github/workflows/ci.yml` існує і є валідним YAML
   (`python -c "import yaml,sys; yaml.safe_load(open('.github/workflows/ci.yml'))"`
   або перевірка у вкладці Actions).
2. Містить рядки `ubuntu-latest`, `windows-latest`, `macos-latest`.
3. Містить виклики `ci.sh` і `ci.bat`.
4. Не містить `secrets.`, `password`, `token:`.
5. Після push у GitHub — три зелені jobs у вкладці Actions.

## Приклад
**Вхід:** `ci.sh`, `ci.bat`
**Очікуваний результат:**
```
CREATED .github/workflows/ci.yml
CHECK matrix (3 OS) ........ PASS
CHECK uses ci.sh/ci.bat .... PASS
CHECK no secrets ........... PASS
```

## Типовий сценарій помилки
| Симптом | Причина | Дія |
|---------|---------|-----|
| Workflow не запускається | гілка не `develop`/`master` або файл не в `.github/workflows/` | Перевірити `on.push.branches` і шлях |
| `ci.sh: Permission denied` на Linux/macOS | файл закомічено без +x (з Windows) | Викликати як `bash ci.sh` (так і зроблено) |
| На Windows виконується `ci.sh` | неправильна умова `if` | Використати `if: runner.os == 'Windows'` / `!= 'Windows'` |
| `No files were found with the provided path: dist/` | збірка впала раніше | Дивитись лог кроку Build & test |
| Помилка YAML (табуляція) | табуляції замість пробілів | Використовувати лише пробіли |
