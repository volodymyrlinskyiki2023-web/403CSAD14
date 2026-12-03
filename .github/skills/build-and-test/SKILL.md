---
name: build-and-test
description: "Налаштування складання Python-проєкту через venv та скрипти ci.sh/ci.bat, юніт-тест test_basic_addition на pytest, формування результату збірки dist/hello.py."
---

# Skill: build-and-test

## Коли застосовувати
- Каркас проєкту створено (`src/hello.py`, `src/add.py` існують).
- Викликається командою `/create-build` або оркестратором `/init` (крок 3).

## Вхідні дані
| Вхід          | Опис |
|---------------|------|
| `src/hello.py`| застосунок |
| `src/add.py`  | функція `add(a, b)` для тесту |
| python        | Python 3.9+ доступний як `python3` (Linux/macOS) або `python` (Windows) |

## Результат (файли)
| Файл                  | Призначення |
|-----------------------|-------------|
| `requirements.txt`    | залежності для venv: `pytest==8.4.2` |
| `pytest.ini`          | `testpaths = tests`, `pythonpath = src`, `addopts = -v` |
| `tests/test_basic.py` | тест `test_basic_addition` (`add(2, 3) == 5`) та `test_hello_message` |
| `ci.sh`               | складання і тести на Linux/macOS |
| `ci.bat`              | складання і тести на Windows |

## Підкоманди складання (кроки ci.sh / ci.bat)
1. **configure** — створити `.venv` (`python -m venv .venv`), якщо його немає.
2. **install** — `.venv/bin/python -m pip install -r requirements.txt`
   (Windows: `.venv\Scripts\python`).
3. **test** — `.venv/bin/python -m pytest` (код ≠ 0 → зупинка).
4. **build** — створити `dist/` і скопіювати `src/hello.py` → `dist/hello.py`.
5. **smoke** — запустити `dist/hello.py` і перевірити, що вивід `Hello, World!`.

Кожен крок друкує заголовок `== <крок> ==`; при помилці скрипт завершується
з ненульовим кодом і повідомленням `ERROR: <крок> failed`.

### Еталонний тест
```python
from add import add
from hello import get_message


def test_basic_addition():
    assert add(2, 3) == 5


def test_hello_message():
    assert get_message() == "Hello, World!"
```

## Перевірки
1. `sh ci.sh` (Windows: `ci.bat`) завершується з кодом 0.
2. У виводі pytest є `test_basic_addition PASSED`.
3. Файл `dist/hello.py` існує; `python dist/hello.py` → `Hello, World!`.
4. `git check-ignore .venv dist` повертає обидва шляхи (не під Git-контролем).

## Приклад
**Вхід:** `src/hello.py`, `src/add.py`
**Очікуваний результат:**
```
== configure ==
== install ==
== test ==
tests/test_basic.py::test_basic_addition PASSED
tests/test_basic.py::test_hello_message PASSED
== build ==
== smoke ==
Hello, World!
BUILD OK: dist/hello.py
```

## Типовий сценарій помилки
| Симптом | Причина | Дія |
|---------|---------|-----|
| `ModuleNotFoundError: No module named 'add'` | pytest не бачить `src/` | Додати `pythonpath = src` у `pytest.ini` (pytest ≥ 7) |
| `No module named pytest` | venv не активовано / пакети не встановлено | Викликати `.venv/bin/python -m pytest`, а не системний `pytest` |
| `ci.sh: $'\r': command not found` | CRLF у `.sh` після редагування на Windows | Додати `*.sh text eol=lf` у `.gitattributes`, перезберегти файл |
| `error: externally-managed-environment` | pip ставить у системний Python | Встановлювати тільки у `.venv` |
| тест FAILED | помилка в `add()` | Зупинитись, показати вивід pytest, не створювати `dist/` |
