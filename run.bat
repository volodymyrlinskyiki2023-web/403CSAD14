@echo off
rem Запуск застосунку на Windows
cd /d "%~dp0"
python src\hello.py %*
exit /b %ERRORLEVEL%
