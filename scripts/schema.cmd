@echo off
rem Regenerates schema.sql as schema.sh does, in a container on the image it names.
setlocal
cd /d "%~dp0.."

for /f "tokens=2 delims==" %%i in ('findstr /b "image=" scripts\schema.sh') do set image=%%i
docker run --rm --user postgres -v "%CD%\src\main\resources\db:/db:ro" -v "%CD%\scripts\schema.sh:/schema.sh:ro" %image% bash /schema.sh --inside > schema.sql.tmp || (del schema.sql.tmp & exit /b 1)
move /y schema.sql.tmp schema.sql >nul
echo schema.sql written.
