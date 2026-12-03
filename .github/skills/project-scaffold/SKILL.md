---
name: project-scaffold
description: "Створення мінімального кросплатформного Python Hello World: структура каталогів, src/hello.py, src/add.py, README.md, .gitignore, скрипти запуску run.sh/run.bat."
---

# Skill: project-scaffold

## Коли застосовувати
- Репозиторій порожній або не містить `src/hello.py`.
- Викликається командою `/create-project` або оркестратором `/init` (крок 2).

## Вхідні дані
| Параметр     | Обов'язковий | За замовчуванням | Приклад |
|--------------|--------------|------------------|---------|
| language     | так          | Python           | Python  |
| project_name | так          | hello            | hello   |

Передумова: поточний каталог — корінь Git-репозиторію (виконано `/git-init`).

## Результат (файли)
| Файл            | Вміст |
|-----------------|-------|
| `src/hello.py`  | функція `main()`, що друкує `Hello, World!`; запуск через `if __name__ == "__main__":` |
| `src/add.py`    | функція `add(a: int, b: int) -> int`, що повертає суму |
| `run.sh`        | запуск `src/hello.py` через `python3` (Linux/macOS) |
| `run.bat`       | запуск `src\hello.py` через `python` (Windows) |
| `README.md`     | назва, ПІП, група, варіант, опис, як запустити агента і проєкт |
| `.gitignore`    | `.venv/`, `dist/`, `build/`, `__pycache__/`, `*.pyc`, `.pytest_cache/`, `.env`, `.vscode/`, `.idea/` (доповнюється без дублів) |
| `.gitattributes`| `*.sh text eol=lf`, `*.bat text eol=crlf` |

Каталоги: `src/`, `tests/`, `docs/`.

### Еталонний вміст
`src/hello.py`
```python
"""Кросплатформний застосунок Hello World."""


def get_message() -> str:
    return "Hello, World!"


def main() -> int:
    print(get_message())
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
```

`src/add.py`
```python
"""Тестова функція для юніт-тесту."""


def add(a: int, b: int) -> int:
    return a + b
```

`run.sh`
```sh
#!/usr/bin/env sh
# Запуск застосунку на Linux/macOS
cd "$(dirname "$0")" || exit 1
exec python3 src/hello.py "$@"
```

`run.bat`
```bat
@echo off
rem Запуск застосунку на Windows
cd /d "%~dp0"
python src\hello.py %*
exit /b %ERRORLEVEL%
```

## Перевірки
1. Файли `src/hello.py`, `src/add.py`, `run.sh`, `run.bat` існують.
2. `python3 src/hello.py` (Windows: `python src\hello.py`) виводить рівно
   `Hello, World!` і завершується з кодом 0.
3. `python3 -c "import sys; sys.path.insert(0,'src'); from add import add; assert add(2,3)==5"`
   завершується з кодом 0.
4. `.gitignore` містить `.venv/` і `dist/`.

## Приклад
**Вхід:** `language=Python, project_name=hello`
**Очікуваний результат:**
```
CREATED src/hello.py
CREATED src/add.py
CREATED run.sh
CREATED run.bat
UPDATED .gitignore (+0 рядків, вже актуальний)
CHECK hello output ........ PASS (Hello, World!)
```

## Типовий сценарій помилки
| Симптом | Причина | Дія |
|---------|---------|-----|
| `python3: command not found` | Python не встановлено або на Windows є лише `python`/`py` | Зупинитись, вивести `ERROR: create-project: Python не знайдено`, порадити встановити Python 3.9+ |
| Вивід `Hello World` замість `Hello, World!` | помилка в тексті | Виправити `get_message()`, повторити перевірку 2 |
| `run.sh: Permission denied` | немає прав на виконання | Запускати через `sh run.sh` або виконати `git update-index --chmod=+x run.sh` |
| `src/hello.py` вже існує | повторний запуск | Не перезаписувати, вивести `SKIP` |
