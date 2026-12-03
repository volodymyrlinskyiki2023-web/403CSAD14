@echo off
rem Складання і тестування на Windows: venv -> pip -> pytest -> dist\ -> smoke
setlocal
cd /d "%~dp0"

if "%PYTHON%"=="" set "PYTHON=python"

echo == configure ==
%PYTHON% --version || goto :fail_configure
if not exist .venv\Scripts\python.exe (
    %PYTHON% -m venv .venv || goto :fail_configure
)
set "VPY=.venv\Scripts\python.exe"

echo == install ==
%VPY% -m pip install --disable-pip-version-check -q -r requirements.txt || goto :fail_install

echo == test ==
%VPY% -m pytest || goto :fail_test

echo == build ==
if not exist dist mkdir dist
copy /Y src\hello.py dist\hello.py >nul || goto :fail_build

echo == smoke ==
for /f "delims=" %%i in ('%VPY% dist\hello.py') do set "OUT=%%i"
echo %OUT%
if not "%OUT%"=="Hello, World!" goto :fail_smoke

echo BUILD OK: dist\hello.py
exit /b 0

:fail_configure
echo ERROR: configure failed
exit /b 1
:fail_install
echo ERROR: install failed
exit /b 1
:fail_test
echo ERROR: test failed
exit /b 1
:fail_build
echo ERROR: build failed
exit /b 1
:fail_smoke
echo ERROR: smoke failed
exit /b 1
