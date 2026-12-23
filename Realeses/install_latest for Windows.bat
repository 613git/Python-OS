@echo off
title Python OS - install latest
cd /d "%USERPROFILE%"

echo STATUS: Installing Git
winget install -e --id Git.Git --accept-package-agreements --accept-source-agreements
echo STATUS: Installing Python
winget install -e --id Python.Python.3.11 --architecture x64 --accept-package-agreements --accept-source-agreements
echo STATUS: Installing 7-Zip
winget install -e --id 7zip.7zip --accept-package-agreements --accept-source-agreements

rem Full paths, because this window does not see the new PATH yet
set "GIT=%ProgramFiles%\Git\cmd\git.exe"
if not exist "%GIT%" set "GIT=%LocalAppData%\Programs\Git\cmd\git.exe"
if not exist "%GIT%" set "GIT=git"
set "PY=%LocalAppData%\Programs\Python\Python311\python.exe"
if not exist "%PY%" set "PY=%ProgramFiles%\Python311\python.exe"
if not exist "%PY%" set "PY=python"

echo STATUS: Installing PyQt5
"%PY%" -m pip install --upgrade pip
"%PY%" -m pip install PyQt5 || goto fail

echo STATUS: Downloading Python OS
if exist "Python-OS\.git" goto update
"%GIT%" clone https://github.com/613git/Python-OS || goto fail
goto install
:update
"%GIT%" -C Python-OS pull || goto fail

:install
echo STATUS: Installing Python OS
cd /d "%USERPROFILE%\Python-OS\Realeses\Python OS v2.0\2.0 (Latest)" || goto fail
"%PY%" Setup.py || goto fail
echo STATUS: Installation complete
timeout /t 30
exit /b 0

:fail
echo STATUS: Installation failed. See the message above.
pause
exit /b 1
