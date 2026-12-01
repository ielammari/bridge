@echo off
rem Development mode: the database, the API at http://localhost:8080 in a window
rem of its own, and the interface at http://localhost:5173, which shows each
rem change on save. Ctrl+C stops the interface; closing the API's window stops it.
setlocal
cd /d "%~dp0.."

if not exist .env copy .env.example .env >nul
docker compose up -d --wait db || exit /b 1

rem The interface runs on the Node version the build pins, kept in target\node.
if not exist target\node\node.exe (
	call mvnw.cmd -q -B frontend:install-node-and-npm@install-node-and-npm || exit /b 1
)
set "PATH=%CD%\target\node;%PATH%"

start "Bridge API" cmd /c mvnw.cmd -q -B spring-boot:run

cd src\main\frontend
call npm ci || exit /b 1
call npm run dev
