@echo off
title VIctory-NVIDIA - GTA 6 (RTX 4050 + DLSS Frame Generation 2x)
cd /d "%~dp0"
echo ============================================================================
echo   GTA 6 - VIctory-NVIDIA (DLSS Performance + Frame Generation 2x Activado)
echo ============================================================================
echo   [Tip]: Presiona F1 dentro del juego para abrir el menu de DLSS/FrameGen,
echo   F3 para ver los FPS, y F8 (o Click Central) para liberar/bloquear el Mouse.
echo ============================================================================
del /q "victory-settings.txt" 2>nul
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "& '.\scripts\play-foxhound.ps1' -Exe 'C:\Users\pedro\Downloads\TermiTorrent\GTA6.Xbox.v1.0.2.1-CYBERLEEK\game_scarlett_master.exe' -SeriesS -Dlss performance -FrameGen -FrameGenX 2 -Fps 60 -More @{VICTORY_MOUSE_CAMERA='1'; VICTORY_MOUSE_AUTO='1'; VICTORY_MOUSE_SENS='1.0'; VICTORY_LEVELS_ON_DEMAND='0'; VICTORY_HELD_LEVELS='1'; VICTORY_PLACED_ORDER='1'; VICTORY_FILL_TITLE='1'; VICTORY_INPLACE='1'; VICTORY_WINDOWS_BAR_MB='768'; VICTORY_CARD_ROOM_FOR_TARGETS_MB='1024'; VICTORY_CARD_ROOM_FOR_TARGETS_SETTLE_MS='3000'; VICTORY_CARD_BUFFERS_MB='640'; VICTORY_CARD_BUFFERS_MIN_KB='64'; VICTORY_MEMORY_CARD_MB='1024'; VICTORY_TEXTURE_ROOM_PERCENT='88'; VICTORY_INDIRECT_MERGE='1'; VICTORY_PORT_CONSTANTS='1'; VICTORY_DSTORAGE_IO='direct'; VICTORY_WINDOW_KB='64'; VICTORY_WINDOW_TAILS='1'; VICTORY_THIN_THREADS='8'; VICTORY_UNDER_THREADS='6'; VICTORY_LAND_THREADS='4'}"
pause
