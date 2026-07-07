@echo off
setlocal EnableExtensions

REM ============================================================
REM  Disable-Vanguard.bat
REM  Stops (STOP) the Riot Vanguard services using ONLY
REM  built-in Windows commands.
REM
REM  WHAT IT DOES:
REM    - Stops the vgc service (Vanguard - user mode)
REM    - Stops the vgk service (Vanguard - kernel-mode driver)
REM
REM  WHAT IT DOES NOT DO (on purpose):
REM    - Does NOT uninstall anything
REM    - Does NOT delete any services
REM    - Does NOT change automatic startup (start= stays the same)
REM    - Does NOT touch, move, or open any Riot/Vanguard file
REM
REM  RESULT: after you RESTART the PC, Vanguard comes back to
REM  normal on its own, because automatic startup was kept intact.
REM ============================================================

REM ---- Auto-elevation: request administrator permission ----
net session >nul 2>&1
if %errorlevel% NEQ 0 (
    echo Requesting administrator permission...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ============================================================
echo   DISABLING RIOT VANGUARD (only stopping the services)
echo ============================================================
echo.

REM ---- 1) Stop vgc (must be stopped BEFORE vgk) ----
echo [1/2] Stopping the vgc service (Vanguard - user mode)...
net stop vgc
if %errorlevel%==0 (
    echo    OK: vgc stopped.
) else (
    echo    Warning: vgc was already stopped or cannot be stopped right now.
)
echo.

REM ---- 2) Stop vgk (kernel-mode driver) ----
echo [2/2] Stopping the vgk service (Vanguard - kernel-mode driver)...
net stop vgk
if %errorlevel%==0 (
    echo    OK: vgk stopped.
) else (
    echo    Warning: vgk may be in use by the system and only stop after a restart.
)
echo.

REM  Note: we do NOT use taskkill on any Riot process.
REM  Force-killing a Riot process could LOOK like tampering.
REM  By stopping the vgc service, the tray icon (vgtray) becomes
REM  harmless on its own and disappears on the next boot.

echo ============================================================
echo   CURRENT SERVICE STATUS:
echo ------------------------------------------------------------
sc query vgc | findstr /I "STATE"
sc query vgk | findstr /I "STATE"
echo ============================================================
echo.
echo Done. Vanguard has been STOPPED (not uninstalled).
echo Automatic startup was KEPT: after you RESTART the PC,
echo Vanguard comes back to normal on its own.
echo.
echo Note: while it is stopped, Valorant will NOT launch.
echo       To play it now, just restart the PC.
echo.
pause
endlocal
