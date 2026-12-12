@echo off
cd /d "%~dp0"

set "JAVA_EXE=java"

where java >nul 2>nul
if %errorlevel%==0 goto run

for %%D in (
    "%APPDATA%\OneLauncher"
    "%LOCALAPPDATA%\OneLauncher"
    "%USERPROFILE%\.onelauncher"
    "%USERPROFILE%\OneLauncher"
    "%APPDATA%\ModrinthApp"
    "%APPDATA%\PrismLauncher"
    "C:\Program Files\Java"
    "C:\Program Files\Eclipse Adoptium"
    "C:\Program Files\Microsoft"
    "C:\Program Files\Zulu"
    "C:\Program Files (x86)\Java"
) do (
    if exist "%%~D" (
        for /f "delims=" %%F in ('dir /b /s "%%~D\java.exe" 2^>nul') do (
            set "JAVA_EXE=%%F"
            goto run
        )
    )
)

echo Could not find Java! Launch Minecraft 1.21.1 once in OneLauncher first, or install Java 21 from adoptium.net.
pause
exit /b 1

:run
"%JAVA_EXE%" -jar packwiz-installer-bootstrap.jar https://raw.githubusercontent.com/OneDust3285/Create-Eth-Ent/refs/heads/main/pack.toml
pause
