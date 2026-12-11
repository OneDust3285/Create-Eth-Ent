@echo off
cd /d "%~dp0"

set "JAVA_EXE=java"

:: 1. Check if global java exists
where java >nul 2>nul
if %errorlevel%==0 goto run

:: 2. Search OneLauncher, Modrinth, Prism, and standard Java folders for java.exe
for %%D in (
    "%APPDATA%\OneLauncher"
    "%LOCALAPPDATA%\OneLauncher"
    "%APPDATA%\ModrinthApp"
    "%APPDATA%\PrismLauncher"
    "C:\Program Files\Java"
    "C:\Program Files\Eclipse Adoptium"
    "C:\Program Files\Microsoft"
) do (
    if exist "%%~D" (
        for /f "delims=" %%F in ('dir /b /s "%%~D\java.exe" 2^>nul') do (
            set "JAVA_EXE=%%F"
            goto run
        )
    )
)

echo Could not find Java! Make sure you have launched Minecraft 1.21.1 at least once in OneLauncher.
pause
exit /b 1

:run
"%JAVA_EXE%" -jar packwiz-installer-bootstrap.jar https://raw.githubusercontent.com/OneDust3285/Create-Eth-Ent/refs/heads/main/pack.toml

pause