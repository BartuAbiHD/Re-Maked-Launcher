@echo off
rem Release build and, with Inno Setup 6, the setup program in dist\.
setlocal
cd /d "%~dp0"
set /p VERSION=<VERSION

cargo build --release -p re-maked-launcher || exit /b 1

set "ISCC=%LOCALAPPDATA%\Programs\Inno Setup 6\ISCC.exe"
if not exist "%ISCC%" set "ISCC=%ProgramFiles(x86)%\Inno Setup 6\ISCC.exe"
if not exist "%ISCC%" set "ISCC=%ProgramFiles%\Inno Setup 6\ISCC.exe"
if not exist "%ISCC%" (
    echo Inno Setup 6 not found: built target\release\re-maked-launcher.exe only.
    exit /b 0
)
"%ISCC%" /Q /DAppVersion=%VERSION% packaging\windows\installer.iss || exit /b 1
echo Setup program: dist\re-maked-launcher-%VERSION%-setup.exe
