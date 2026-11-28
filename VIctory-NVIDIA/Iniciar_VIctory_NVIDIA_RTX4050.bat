@echo off
title VIctory-NVIDIA - GTA 6 (RTX 4050 Optimizado + DLSS + Teclado y Mouse)
cd /d "%~dp0"
echo ============================================================================
echo   GTA 6 - VIctory-NVIDIA (Optimizado para RTX 4050 Laptop 6GB + 32GB RAM)
echo ============================================================================
echo   [Controles Teclado + Mouse]:
echo   - Moverse: W / A / S / D
echo   - Camara:  Mover el Mouse (F8 o Click Central libera/bloquea el cursor)
echo   - Disparar / Acelerar (RT): Click Izquierdo del Mouse (o tecla Z)
echo   - Apuntar / Frenar (LT):    Click Derecho del Mouse
echo   - Correr / Saltar / Confirmar (A): Espacio o Enter
echo   - Entrar/Salir Vehiculo (Y): F o Y
echo   - Recargar / Accion (X):     R o X
echo   - Agacharse / Volver (B):    C o Backspace
echo   - Rueda de Armas / Cubrirse (LB / RB): Q / E
echo   - Menu del Juego / Mapa:     Esc / Tab
echo   - Menu de Ajustes (DLSS / FrameGen 2x / FPS): F1
echo   - Panel de FPS y Estadisticas: F3
echo ============================================================================
del /q "victory-settings.txt" 2>nul
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "& '.\scripts\play-foxhound.ps1' -Exe 'C:\Users\pedro\Downloads\TermiTorrent\GTA6.Xbox.v1.0.2.1-CYBERLEEK\game_scarlett_master.exe' -SeriesS -Dlss performance -NoFrameGenReady -Fps 60 -More @{VICTORY_MOUSE_CAMERA='1'; VICTORY_MOUSE_AUTO='1'; VICTORY_MOUSE_SENS='1.0'; VICTORY_LEVELS_ON_DEMAND='0'; VICTORY_HELD_LEVELS='1'; VICTORY_PLACED_ORDER='1'; VICTORY_FILL_TITLE='1'; VICTORY_INPLACE='1'; VICTORY_WINDOWS_BAR_MB='1024'; VICTORY_CARD_ROOM_FOR_TARGETS_MB='1024'; VICTORY_CARD_ROOM_FOR_TARGETS_SETTLE_MS='3000'; VICTORY_CARD_BUFFERS_MB='768'; VICTORY_CARD_BUFFERS_MIN_KB='64'; VICTORY_MEMORY_CARD_MB='1280'; VICTORY_TEXTURE_ROOM_PERCENT='94'; VICTORY_INDIRECT_MERGE='1'; VICTORY_PORT_CONSTANTS='1'; VICTORY_DSTORAGE_IO='direct'; VICTORY_WINDOW_KB='64'; VICTORY_WINDOW_TAILS='1'; VICTORY_THIN_THREADS='8'; VICTORY_UNDER_THREADS='6'; VICTORY_LAND_THREADS='4'}"
pause
