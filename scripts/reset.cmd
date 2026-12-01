@echo off
rem Starts the demo as start.cmd does, on an emptied database reloaded with the
rem example data, dated from today.
setlocal
set BRIDGE_DEMO_RESET=true
call "%~dp0start.cmd" %*
