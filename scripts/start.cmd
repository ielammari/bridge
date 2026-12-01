@echo off
rem Starts the demo: the database, then Bridge built from the sources, at
rem http://localhost:8080. Arguments go to Bridge, for example --server.port=8081.
setlocal
cd /d "%~dp0.."

if not exist .env copy .env.example .env >nul
docker compose up -d --wait db || exit /b 1

echo Building Bridge. The first build downloads its dependencies and takes a few minutes.
call mvnw.cmd -q -B -DskipTests package || exit /b 1
java -jar target\bridge.jar %*
