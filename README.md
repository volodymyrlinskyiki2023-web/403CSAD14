# Лабораторна робота №1 — AI-агент build-engineer (Python Hello World)

**Студент:** Лінський Володимир Михайлович · **Група:** КІ-403 · **Варіант:** 14 (Python, venv + скрипти запуску, pytest)

Кросплатформний застосунок Hello World на Python, створений AI-агентом
`build-engineer` для VS Code Copilot. Агент генерує вихідний код, систему
складання (venv + `ci.sh`/`ci.bat`), юніт-тест на pytest і CI у GitHub Actions
для Windows, Linux і macOS.

## Структура агента
| Компонент | Файл |
|-----------|------|
| Manifest | `.github/agents/build-engineer.agent.md` |
| Skills | `.github/skills/project-scaffold/`, `build-and-test/`, `github-actions/` |
| Commands | `.github/prompts/git-init`, `create-project`, `create-build`, `create-actions`, `check` |
| Orchestrator | `.github/prompts/init.prompt.md` |

Докладно: [docs/architecture.md](docs/architecture.md), запуск: [docs/usage.md](docs/usage.md),
журнал AI: [docs/ai-log.md](docs/ai-log.md).

## Запуск агента
1. Відкрити репозиторій у VS Code з розширенням GitHub Copilot (Copilot Chat).
2. У Copilot Chat вибрати агента **build-engineer**.
3. Ввести `/init` — агент послідовно виконає `git-init → create-project →
   create-build → create-actions → check`.
4. Перевірка без змін: `/check`.

## Запуск проєкту
| Дія | Linux / macOS | Windows |
|-----|---------------|---------|
| Складання + тести | `bash ci.sh` | `ci.bat` |
| Запуск із сирців | `sh run.sh` | `run.bat` |
| Запуск результату збірки | `python3 dist/hello.py` | `python dist\hello.py` |
| Тільки тести | `.venv/bin/python -m pytest -v` | `.venv\Scripts\python -m pytest -v` |

Очікуваний вивід програми: `Hello, World!`

## Вимоги
Python 3.9+ (з модулем `venv`), Git.
