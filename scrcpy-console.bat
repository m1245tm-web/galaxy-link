@echo off
setlocal EnableExtensions EnableDelayedExpansion

rem Always run from the folder that contains this launcher.
set "BASE=%~dp0"
pushd "%BASE%" >nul 2>&1
if errorlevel 1 (
    echo Unable to open the scrcpy folder.
    pause
    exit /b 1
)

title scrcpy - Galaxy Tab A9
echo ==========================================
echo   scrcpy - Galaxy Tab A9 connection check
echo ==========================================

if not exist "%BASE%adb.exe" (
    echo ERROR: adb.exe is missing from this folder.
    pause
    popd
    exit /b 1
)
if not exist "%BASE%scrcpy.exe" (
    echo ERROR: scrcpy.exe is missing from this folder.
    pause
    popd
    exit /b 1
)

echo Starting ADB...
"%BASE%adb.exe" start-server
if errorlevel 1 (
    echo.
    echo ERROR: ADB could not start.
    echo Close other Android tools and run this launcher again.
    pause
    popd
    exit /b 1
)

set "DEVICE="
set "UNAUTHORIZED="
set "OFFLINE="

rem Wireless debugging uses a new TCP port from time to time. Discover it
rem through mDNS and connect before reading the device list.
set "ENDPOINT="
for /f "tokens=3" %%C in ('"%BASE%adb.exe" mdns services ^| findstr "_adb-tls-connect._tcp"') do if not defined ENDPOINT set "ENDPOINT=%%C"
if defined ENDPOINT "%BASE%adb.exe" connect "!ENDPOINT!" >nul 2>&1

for /f "skip=1 tokens=1,2" %%A in ('"%BASE%adb.exe" devices') do (
    if /I "%%B"=="device" if not defined DEVICE set "DEVICE=%%A"
    if /I "%%B"=="unauthorized" set "UNAUTHORIZED=1"
    if /I "%%B"=="offline" set "OFFLINE=1"
)

if defined UNAUTHORIZED (
    echo.
    echo The tablet is waiting for USB debugging approval.
    echo Unlock the Galaxy Tab A9, approve the RSA prompt, then run again.
    pause
    popd
    exit /b 1
)
if defined OFFLINE (
    echo.
    echo The tablet is offline. Unplug and reconnect the USB cable.
    pause
    popd
    exit /b 1
)
if not defined DEVICE (
    echo.
    echo No Android device was detected.
    echo For Galaxy Tab A9: use a data cable, select File Transfer on the tablet,
    echo and try another USB port. USB debugging alone is not enough.
    pause
    popd
    exit /b 1
)

echo Device detected: !DEVICE!
echo Starting scrcpy...
"%BASE%scrcpy.exe" --serial "!DEVICE!" --pause-on-exit=if-error %*
set "RC=%ERRORLEVEL%"
popd
exit /b %RC%
