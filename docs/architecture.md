# Архітектура агента build-engineer

## Які проблеми вирішує агент
Ручне створення навіть простого проєкту щоразу відбувається по-різному: можна
забути тест, `.gitignore` для `.venv/`, правильні закінчення рядків у скриптах
або одну з ОС у CI. Агент фіксує процес у вигляді manifest + skills + commands,
тому результат відтворюваний: запуск `/init` у гілці `develop` дає той самий
проєкт, що й у гілці `feature/lab1`.

## Компоненти
| Компонент | Файл | Призначення | Вхід → результат |
|-----------|------|-------------|------------------|
| Manifest | `.github/agents/build-engineer.agent.md` | роль, область відповідальності, правила роботи з файлами, заборонені дії, критерії завершення | правила для всіх skills і commands |
| Skill project-scaffold | `.github/skills/project-scaffold/SKILL.md` | каркас проєкту | `language=Python, project_name=hello` → `src/hello.py`, `src/add.py`, `run.sh`, `run.bat`, `README.md` |
| Skill build-and-test | `.github/skills/build-and-test/SKILL.md` | venv, тест, скрипти складання | `src/*.py` → `requirements.txt`, `pytest.ini`, `tests/test_basic.py`, `ci.sh`, `ci.bat` |
| Skill github-actions | `.github/skills/github-actions/SKILL.md` | CI для трьох ОС | `ci.sh`, `ci.bat` → `.github/workflows/ci.yml` |
| Command git-init | `.github/prompts/git-init.prompt.md` | перевірка репозиторію, `.gitignore`, `.gitattributes`, стан Git | репозиторій → `.gitignore` |
| Command create-project | `.github/prompts/create-project.prompt.md` | викликає project-scaffold | репозиторій → каркас |
| Command create-build | `.github/prompts/create-build.prompt.md` | викликає build-and-test | каркас → складання і тести |
| Command create-actions | `.github/prompts/create-actions.prompt.md` | викликає github-actions | `ci.sh`, `ci.bat` → `ci.yml` |
| Command check | `.github/prompts/check.prompt.md` | тільки читання: 12 перевірок | проєкт → таблиця PASS/FAIL |
| Orchestrator init | `.github/prompts/init.prompt.md` | запускає команди по черзі, зупиняється при помилці | репозиторій → готовий проєкт і звіт |

## Схема взаємодії
```mermaid
flowchart LR
    M[Manifest<br/>build-engineer.agent.md] -.правила.-> I
    I[/init/] --> G[/git-init/]
    G --> CP[/create-project/] --> CB[/create-build/] --> CA[/create-actions/] --> CH[/check/]
    CP -.читає.-> S1[skill project-scaffold]
    CB -.читає.-> S2[skill build-and-test]
    CA -.читає.-> S3[skill github-actions]
    CH --> R{усі PASS?}
    R -- так --> OK[INIT: SUCCESS]
    R -- ні --> ERR[INIT: FAILED + причина]
```

## Дані між етапами
| Етап | Передає далі |
|------|--------------|
| git-init | корінь репозиторію, `.gitignore` з `.venv/`, `dist/` |
| create-project | `src/hello.py` (функції `get_message`, `main`), `src/add.py` (`add`) |
| create-build | `ci.sh`, `ci.bat`, які викликає CI; `dist/hello.py` |
| create-actions | `ci.yml` |
| check | таблиця PASS/FAIL, `RESULT: PASSED/FAILED` |

## Обробка помилок оркестратором
- Перед стартом перевіряються передумови (Git, Python 3.9+).
- Після кожного кроку — статус `OK`/`FAILED`; при `FAILED` наступні кроки не виконуються,
  виводиться причина і команда для повторного запуску з того самого кроку.
- `init` вважається успішним лише за `RESULT: PASSED` від `/check`.
- Скрипти `ci.sh`/`ci.bat` повертають ненульовий код і `ERROR: <крок> failed` при будь-якій помилці
  (configure, install, test, build, smoke).

## Відповідність формату VS Code Copilot
| Роль за методичкою | Формат Copilot | Розташування |
|--------------------|----------------|--------------|
| Agent manifest | custom agent (`*.agent.md`, frontmatter `description`, `tools`) | `.github/agents/` |
| Skill | agent skill (`SKILL.md`, frontmatter `name`, `description`) | `.github/skills/<name>/` |
| Command | prompt file (`*.prompt.md`, frontmatter `agent`, `description`), виклик `/назва` | `.github/prompts/` |
| Orchestrator | prompt file `init.prompt.md` | `.github/prompts/` |

Замість `CMakeLists.txt` з рекомендованої структури (варіант C++) для Python
використано `requirements.txt` + `pytest.ini` + скрипти `ci.sh`/`ci.bat`.
Роль «виконуваного файлу hello» виконує `dist/hello.py`, роль каталогу `build/` — `.venv/` і `dist/`.
