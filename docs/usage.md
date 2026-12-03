# Інструкція з використання

## 1. Запуск агента (VS Code + GitHub Copilot)
1. `git clone <url-репозиторію>` і `git checkout develop`.
2. Створити робочу гілку: `git checkout -b feature/lab1`.
3. Відкрити папку у VS Code, увійти в GitHub Copilot.
4. Відкрити Copilot Chat → у списку агентів вибрати **build-engineer**.
5. Ввести:
   ```
   /init
   ```
   Агент виконає `git-init → create-project → create-build → create-actions → check`
   і виведе фінальний звіт.
6. Окремі операції: `/git-init`, `/create-project`, `/create-build`, `/create-actions`, `/check`.

> Якщо агенти/prompt files не видно: у налаштуваннях VS Code увімкнути
> `chat.promptFiles` та `chat.useAgentSkills` (назви можуть змінюватися з версіями).

## 2. Локальна перевірка
Linux / macOS:
```
bash ci.sh
python3 dist/hello.py
.venv/bin/python -m pytest -v
```
Windows (cmd):
```
ci.bat
python dist\hello.py
.venv\Scripts\python -m pytest -v
```

Очікувано: `test_basic_addition PASSED`, `BUILD OK: dist/hello.py`, вивід програми `Hello, World!`.

## 3. Перевірка Git
```
git status
git ls-files
git check-ignore -v .venv dist
```
`.venv/` і `dist/` не повинні з'являтися в `git ls-files`.

## 4. Перевірка реакції на помилку
1. Змінити в `src/add.py` `return a + b` на `return a + b + 1`.
2. `bash ci.sh` (або `ci.bat`) → `FAILED tests/test_basic.py::test_basic_addition`, `ERROR: test failed`, код виходу 1.
3. `/check` → рядок 8 `FAIL`, `RESULT: FAILED`.
4. Повернути `return a + b`.

## 5. GitHub Actions
Workflow `.github/workflows/ci.yml` запускається при `push` і `pull_request` у `develop` та `master`
(а також вручну — `workflow_dispatch`). Результати — вкладка **Actions**, артефакти `hello-<os>`.
