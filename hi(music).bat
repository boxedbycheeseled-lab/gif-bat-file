@echo off
setlocal

:: ===== AUDIO LINK =====
set "audio=https://raw.githubusercontent.com/boxedbycheeseled-lab/idk-pal-/main/audio.mp3"
set "audiotemp=%TEMP%\audio.mp3"

:: ===== DOWNLOAD AUDIO IF MISSING =====
if not exist "%audiotemp%" (
    echo Downloading audio...
    powershell -Command "Invoke-WebRequest '%audio%' -OutFile '%audiotemp%'"
)

:: ===== AUDIO LOOP =====
:loop
:: Play audio minimized
start "" /min wmplayer "%audiotemp%"
:: Wait 100 seconds (1:40) before replay
timeout /t 100 /nobreak >nul
:: Stop previous instance
taskkill /im wmplayer.exe /f >nul 2>nul
goto loop