@echo off
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\RunMRU" /f
echo Historico do Executar foi limpo.
pause