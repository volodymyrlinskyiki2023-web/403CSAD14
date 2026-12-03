---
agent: build-engineer
description: "Тільки читання: перевіряє структуру, конфігурацію, складання, тести, YAML workflow і Git; виводить таблицю PASS/FAIL."
---

# /check

**Режим: тільки читання.** Команда не створює, не змінює і не видаляє файли
проєкту (дозволено лише запуск `ci.sh`/`ci.bat`, які пишуть у ігноровані `.venv/` і `dist/`).

## Передумови
- Корінь Git-репозиторію.

## Перевірки
| #  | Перевірка | Як перевірити |
|----|-----------|---------------|
| 1  | Manifest агента | `.github/agents/build-engineer.agent.md` існує, містить розділи «Роль», «Заборонені дії», «Критерії успішного завершення» |
| 2  | Skills | 3 файли `.github/skills/*/SKILL.md`, у кожному «Вхідні дані», «Результат», «Перевірки» |
| 3  | Commands | 6 файлів `.github/prompts/*.prompt.md` |
| 4  | Порядок init | у `init.prompt.md` порядок git-init → create-project → create-build → create-actions → check |
| 5  | Вихідні файли | `src/hello.py`, `src/add.py`, `tests/test_basic.py` |
| 6  | Конфігурація | `requirements.txt`, `pytest.ini`, `run.sh`, `run.bat`, `ci.sh`, `ci.bat` |
| 7  | Складання | `sh ci.sh` (Windows: `ci.bat`) → код 0 |
| 8  | Тест | у виводі `test_basic_addition PASSED` |
| 9  | Результат збірки | `dist/hello.py` існує, вивід `Hello, World!` |
| 10 | Workflow | `ci.yml` валідний YAML, 3 ОС, викликає `ci.sh`/`ci.bat` |
| 11 | Git: ігнорування | `git ls-files` не містить `.venv/`, `dist/`, `__pycache__/`, `.env` |
| 12 | Git: секрети | `git grep -nIiE "(api[_-]?key|password|secret|token)\s*[:=]"` — нічого |

## Формат виводу
```
| #  | Перевірка          | Статус | Деталі |
|----|--------------------|--------|--------|
| 1  | Manifest агента    | PASS   | ...    |
...
RESULT: PASSED (12/12)
```
Якщо хоча б одна перевірка FAIL — `RESULT: FAILED (n/12)` і список причин.

## Повідомлення про помилку
`FAIL` з конкретною причиною в стовпці «Деталі», наприклад
`FAIL | test_basic_addition FAILED: assert 6 == 5`.

## Повторний запуск
Завжди безпечний (не змінює відстежувані файли).
