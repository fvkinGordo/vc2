@echo off
title Vice-Tay - GTA 6 (Series X)
cd /d "%~dp0"
echo Iniciando GTA 6 con Vice-Tay (Perfil Laptop + Series X)...
echo [Tip] Presiona F3 dentro del juego para mostrar/ocultar el panel de FPS, y F11 o Alt+Enter para pantalla completa.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File ".\scripts\play.ps1" -Exe "C:\Users\pedro\Downloads\TermiTorrent\GTA6.Xbox.v1.0.2.1-CYBERLEEK\game_scarlett_master.exe" -Console series-x -Machine laptop -Windowed
pause
