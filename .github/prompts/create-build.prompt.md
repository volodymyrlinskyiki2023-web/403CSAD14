---
agent: build-engineer
description: "Викликає skill build-and-test: створює requirements.txt, pytest.ini, тест і скрипти складання ci.sh/ci.bat."
---

# /create-build

## Передумови
- Існують `src/hello.py` і `src/add.py` (виконано `/create-project`).
- Доступний Python 3.9+ з модулем `venv`.

## Дії
1. Прочитати skill [build-and-test](../skills/build-and-test/SKILL.md).
2. Створити `requirements.txt` (`pytest==8.4.2`) і `pytest.ini`.
3. Створити `tests/test_basic.py` з тестами `test_basic_addition` і `test_hello_message`.
4. Створити `ci.sh` і `ci.bat` з кроками configure → install → test → build → smoke.
5. Запустити `sh ci.sh` (Windows: `ci.bat`) і показати вивід.

## Очікувані файли
`requirements.txt`, `pytest.ini`, `tests/test_basic.py`, `ci.sh`, `ci.bat`;
після запуску — `.venv/` і `dist/hello.py` (не комітяться).

## Команди перевірки
```
sh ci.sh                                   # Windows: ci.bat
.venv/bin/python -m pytest -v              # Windows: .venv\Scripts\python -m pytest -v
python3 dist/hello.py                      # Hello, World!
git check-ignore .venv dist
```

## Повідомлення про помилку
- `ERROR: create-build: src/add.py не знайдено — спочатку виконайте /create-project`
- `ERROR: create-build: тести не пройшли` (+ вивід pytest)
- `ERROR: create-build: dist/hello.py не створено`

## Повторний запуск
Безпечний: `.venv` перевикористовується, `dist/hello.py` перезаписується свіжою
копією, існуючі тести не дублюються.
