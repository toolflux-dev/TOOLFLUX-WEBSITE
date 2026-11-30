@echo off
rem Drawing to STEP desk loop. Started (hidden) only by the "Drawing to STEP" desktop icon (dts-start.vbs).
rem Each start refreshes _app to the code live on toolflux.co.in (origin/main); if the desk crashes it is
rem restarted after 30 s. Exit code 3 = a desk is already running. Exit code 4 = stopped from the dashboard.
title Drawing to STEP desk
cd /d "%~dp0_app"
set DTS_NO_BROWSER=1
:loop
git fetch -q origin 2>nul && git checkout -q --detach origin/main 2>nul
echo %date% %time% starting desk >> "%~dp0desk-autostart.log"
node dts-desk.js >> "%~dp0desk-autostart.log" 2>&1
if %errorlevel%==3 (
  echo %date% %time% another desk is already running, this copy stops >> "%~dp0desk-autostart.log"
  goto :eof
)
if %errorlevel%==4 (
  echo %date% %time% stopped from the dashboard >> "%~dp0desk-autostart.log"
  goto :eof
)
echo %date% %time% desk stopped, restarting in 30 s >> "%~dp0desk-autostart.log"
timeout /t 30 /nobreak >nul
goto loop
