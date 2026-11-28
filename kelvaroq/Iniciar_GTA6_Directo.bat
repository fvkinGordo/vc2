@echo off
title Kelvaroq - GTA 6 Launcher
cd /d "%~dp0"
set VICTORY_GAME_DIR=C:\Users\pedro\Downloads\TermiTorrent\GTA6.Xbox.v1.0.2.1-CYBERLEEK
set VICTORY_TEXTURE_STAGE_MB=64
set VICTORY_CARD_BUFFERS_MB=256
set VICTORY_QUEUE2_LANDING_MB=32
set VICTORY_WIDE_THREADS=5
echo Iniciando GTA 6 con Kelvaroq en RTX 4050...
".\kelvaroq-cli.exe.bak" play "C:\Users\pedro\Downloads\TermiTorrent\GTA6.Xbox.v1.0.2.1-CYBERLEEK\game_scarlett_master.exe"
pause
