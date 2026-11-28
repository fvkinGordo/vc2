@echo off
title Vice-Tay - GTA 6 (RTX 4050 Optimizado + DLSS + Teclado y Mouse)
cd /d "%~dp0"
echo ============================================================================
echo   GTA 6 - Vice-Tay (Perfil Laptop RTX 4050 6GB + DLSS + Teclado y Mouse)
echo ============================================================================
echo   [Controles Teclado + Mouse (Opcion B - Bloq Mayus)]:
echo   - W / A / S / D: SIEMPRE mueve el Stick Izquierdo (camina a pie y dobla el auto)
echo   - Bloq Mayus APAGADO (Modo A Pie):
echo     * W/A/S/D camina, Espacio corre/salta, Click Izq dispara, Click Der apunta
echo   - Bloq Mayus ENCENDIDO (o tecla G - Modo Auto):
echo     * W acelera (RT), S frena/marcha atras (LT), A/D dobla, Espacio freno de mano (RB)
echo   - Subir / Bajar del Auto: F  ^|  Bocina / Sigilo: Shift Izquierdo
echo   - Camara:  Mover el Mouse (F8 o Click Central libera/bloquea el cursor)
echo   - Recargar / Soltar (X):     R   ^|  Agacharse / Volver (B): C o Backspace
echo   - Rueda de Armas / Cubrirse (LB / RB): Q / E
echo   - Panel de FPS: F3  ^|  Pantalla Completa: F11 o Alt+Enter
echo ============================================================================
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "& '.\scripts\play.ps1' -Exe 'C:\Users\pedro\Downloads\TermiTorrent\GTA6.Xbox.v1.0.2.1-CYBERLEEK\game_scarlett_master.exe' -Console series-s -Machine laptop -Dlss performance -Windowed -More @{VICTORY_MOUSE_CAMERA='1'; VICTORY_MOUSE_AUTO='1'; VICTORY_MOUSE_SENS='1.0'; VICTORY_LEVELS_ON_DEMAND='0'; VICTORY_HELD_LEVELS='1'; VICTORY_PLACED_ORDER='1'; VICTORY_FILL_TITLE='1'; VICTORY_INPLACE='1'; VICTORY_WINDOWS_BAR_MB='1024'; VICTORY_CARD_ROOM_FOR_TARGETS_MB='1024'; VICTORY_CARD_BUFFERS_MB='768'; VICTORY_CARD_BUFFERS_MIN_KB='64'; VICTORY_MEMORY_CARD_MB='1280'; VICTORY_TEXTURE_ROOM_PERCENT='94'; VICTORY_THIN_THREADS='8'; VICTORY_UNDER_THREADS='6'; VICTORY_LAND_THREADS='4'}"
pause
