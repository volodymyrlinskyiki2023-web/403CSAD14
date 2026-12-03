---
agent: build-engineer
description: "Оркестратор: послідовно запускає git-init, create-project, create-build, create-actions і check; зупиняється при першій помилці."
---

# /init — оркестратор

Параметри: `language=${input:language:Python}`, `project_name=${input:project_name:hello}`.

## Передумови (перевірити перед стартом)
1. `git --version` — Git встановлено.
2. `python3 --version` (Windows: `python --version`) — Python 3.9+.
3. Поточний каталог — корінь репозиторію; у робочому дереві немає незбережених
   змін у файлах, які агент створюватиме (інакше — попередити і зупинитися).

Якщо передумова не виконана — `ERROR: init: <передумова>` і зупинка.

## Послідовність
| Крок | Command | Вхід від попереднього кроку | Результат |
|------|---------|-----------------------------|-----------|
| 1 | [/git-init](git-init.prompt.md) | — | репозиторій, `.gitignore`, `.gitattributes` |
| 2 | [/create-project](create-project.prompt.md) | репозиторій | `src/hello.py`, `src/add.py`, `run.sh`, `run.bat`, `README.md` |
| 3 | [/create-build](create-build.prompt.md) | `src/*.py` | `requirements.txt`, `pytest.ini`, `tests/test_basic.py`, `ci.sh`, `ci.bat`, `dist/hello.py` |
| 4 | [/create-actions](create-actions.prompt.md) | `ci.sh`, `ci.bat` | `.github/workflows/ci.yml` |
| 5 | [/check](check.prompt.md) | увесь проєкт | таблиця PASS/FAIL |

Додатково після кроку 4: створити/оновити `docs/usage.md` (команди запуску агента
і локальної перевірки), якщо його немає.

## Правила
- Виконувати кроки **строго по черзі**.
- Після кожного кроку виводити `STEP <n>/5 <command>: OK` або `FAILED`.
- При першому `FAILED` — **зупинитись**, не виконувати наступні кроки, вивести
  причину і команду для повторного запуску з цього кроку.
- Не приховувати помилки і не позначати роботу успішною без `RESULT: PASSED` від `/check`.
- Не виконувати `git commit` / `git push` — у кінці лише запропонувати команди.

## Фінальний звіт
```
STEP 1/5 git-init ........ OK
STEP 2/5 create-project .. OK
STEP 3/5 create-build .... OK
STEP 4/5 create-actions .. OK
STEP 5/5 check ........... OK (12/12 PASS)
INIT: SUCCESS
Створені файли: ...
Пропущені (вже існували): ...
Далі: git add . && git commit -m "..." && git push -u origin <гілка>
```

## Повторний запуск
Безпечний: усі команди ідемпотентні, існуючі файли пропускаються, `.gitignore`
не дублюється.
