@echo off
SETLOCAL EnableDelayedExpansion
TITLE WaveLounge Ultimate Sentinel
color 0B

:: --- 1. CONFIGURATION (CHECK THESE CAREFULLY) ---
set "CH_NAME=wavelounge"
set "TEMP_LIMIT=85"
set "SAFE_TEMP=69"
set "VLC_PATH=C:\Program Files\VideoLAN\VLC\vlc.exe"
set "OBS_DIR=C:\Program Files\obs-studio\bin\64bit"
set "OBS_EXE=obs64.exe"

:: --- 2. PATH VERIFICATION (Stops crashes before they start) ---
if not exist "%VLC_PATH%" (echo [ERROR] VLC not found at %VLC_PATH% & pause & exit)
if not exist "%OBS_DIR%\%OBS_EXE%" (echo [ERROR] OBS not found at %OBS_DIR% & pause & exit)

:master_loop
cls
:: --- 3. COOLING MODE (ACTIVE UNTIL SAFE) ---
echo [SYSTEM] Cooling Phase: Ensuring hardware is safe...
powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR PROCTHROTTLEMAX 5
powercfg -setactive SCHEME_CURRENT

:temp_check
set "cpu_temp=0"
for /f "tokens=2 delims==" %%A in ('wmic /namespace:\\root\wmi PATH MSAcpi_ThermalZoneTemperature get CurrentTemperature /value 2^>nul') do (
    set /a "raw=%%A"
    set /a "cpu_temp=(!raw! / 10) - 273"
)

:: If temp is too high, wait 60 seconds and check again
if !cpu_temp! GTR %SAFE_TEMP% (
    echo [WAIT] Current: !cpu_temp!C. Needs to be %SAFE_TEMP%C. Checking in 60s...
    timeout /t 60 /nobreak
    goto temp_check
)

:: --- 4. PRE-STREAM OPTIMIZATION ---
echo [SYSTEM] Temp Safe (!cpu_temp!C). Preparing Stream...
powercfg -setacvalueindex SCHEME_CURRENT SUB_PROCESSOR PROCTHROTTLEMAX 99
powercfg -setactive SCHEME_CURRENT
del /q /s /f %temp%\* >nul 2>&1

:: --- 5. START OBS ---
echo [SYSTEM] Starting OBS...
pushd "%OBS_DIR%"
start "" "%OBS_EXE%" --startstreaming --run-from-config
popd
timeout /t 15 >nul

:: --- 6. START VLC MONITOR (30 MINS) ---
echo =========================================================
echo   LIVE: %CH_NAME% | TEMP: !cpu_temp!C
echo =========================================================
streamlink "twitch.tv/%CH_NAME%" worst --player "%VLC_PATH%" --player-args "--fullscreen --no-video-title-show --avcodec-hw=none --aout=directsound --run-time=1800 --play-and-exit"

:: --- 7. PLANNED REFRESH ---
echo [CYCLE COMPLETE] Resetting apps...
taskkill /F /IM %OBS_EXE% /T >nul 2>&1
taskkill /F /IM vlc.exe /T >nul 2>&1

echo [RESTING] Waiting 10 minutes before next safety check...
timeout /t 600 /nobreak
goto master_loop