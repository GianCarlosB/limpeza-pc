@echo off
setlocal

set "STEAM_CACHE=%LocalAppData%\Steam\htmlcache"

if not exist "%STEAM_CACHE%" (
    echo A pasta nao foi encontrada:
    echo %STEAM_CACHE%
    pause
    exit /b
)

echo Enviando a pasta "htmlcache" do aplicativo Steam para a Lixeira...

powershell -NoProfile -ExecutionPolicy Bypass -Command "$shell=New-Object -ComObject Shell.Application;$parent=$shell.Namespace((Split-Path '%STEAM_CACHE%'));$item=$parent.ParseName('htmlcache');if($item){$item.InvokeVerb('delete')}"

echo.
echo Concluido.
pause