@echo off

net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Este script precisa ser executado como Administrador.
    echo Solicitando elevacao de privilegios...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo.
echo Removendo arquivos de cache de icones...
echo.

if exist "%userprofile%\AppData\Local\IconCache.db" (
    attrib -h -s "%userprofile%\AppData\Local\IconCache.db"
    del /f /q "%userprofile%\AppData\Local\IconCache.db" >nul 2>&1
    echo  - IconCache.db removido
)

echo.
echo Limpeza concluida!
echo.
pause