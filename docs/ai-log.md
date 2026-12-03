# Журнал взаємодії з AI

| # | Запит | Важлива відповідь / результат | Рішення |
|---|-------|-------------------------------|---------|
| 1 | Спроєктувати агента для варіанту 14 (Python, venv + скрипти, pytest, GitHub Actions) у форматі VS Code Copilot | Структура: manifest `build-engineer.agent.md`, 3 skills, 6 prompt files | Прийнято; формат Copilot описано в `docs/architecture.md` |
| 2 | Створити manifest з роллю, забороненими діями і критеріями завершення | Додано заборону `git push --force`, `reset --hard`, видалення файлів, автоматичних комітів | Прийнято без змін |
| 3 | Створити skills з прикладом входу, результатом, перевірками і сценаріями помилок | 3 `SKILL.md` з таблицями помилок | Прийнято |
| 4 | Створити commands і оркестратор `init` | `init` зупиняється при першому FAILED, успіх лише при `RESULT: PASSED` | Прийнято |
| 5 | Згенерувати `ci.yml` | Workflow з matrix для 3 ОС, кроки checkout → setup-python → `ci.sh`/`ci.bat` → upload-artifact | За вимогою методички `ci.yml` лише викликає скрипти; правило «без pip/pytest у workflow» явно записано в skill github-actions |
| 6 | Запуск на Linux/macOS через `./ci.sh` | Ризик `Permission denied`, якщо файл закомічено з Windows без біта +x | Виклик змінено на `bash ci.sh`; додано `.gitattributes` (`*.sh eol=lf`) проти помилки `$'\r': command not found` |
| 7 | Запуск pytest без `pythonpath` у `pytest.ini` | **Помилка:** `ModuleNotFoundError: No module named 'add'` — тести лежать у `tests/`, а модулі в `src/` | **Виправлено**: у `pytest.ini` додано `pythonpath = src`; сценарій помилки внесено в skill build-and-test |
| 8 | Навмисно зламати тест (`return a + b + 1`) | `FAILED test_basic_addition - assert 6 == 5`, `ERROR: test failed`, код 1, `dist/` не оновлюється | Перевірка спрацьовує коректно; код повернуто |
| 9 | Локальна збірка `bash ci.sh` | `2 passed`, `Hello, World!`, `BUILD OK: dist/hello.py` | Прийнято |

## Запуск агента у VS Code Copilot
<!-- Додайте сюди вивід /init та /check з Copilot Chat -->
