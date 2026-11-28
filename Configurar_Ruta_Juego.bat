@echo off
chcp 65001 >nul
title Configurar Ruta de GTA 6 - VC2
cd /d "%~dp0"
echo ============================================================================
echo   Configurador Automatico de Ruta para GTA 6 (VIctory-NVIDIA / Vice-Tay / Kelvaroq)
echo ============================================================================
echo.
set /p "GAME_DIR=Pega aca la ruta de la carpeta donde tenes GTA 6 (donde esta game_scarlett_master.exe): "
set "GAME_DIR=%GAME_DIR:"=%"
if "%GAME_DIR:~-1%"=="\" set "GAME_DIR=%GAME_DIR:~0,-1%"

if not exist "%GAME_DIR%\game_scarlett_master.exe" (
    echo.
    echo [ERROR] No se encontro "game_scarlett_master.exe" dentro de:
    echo   %GAME_DIR%
    echo Verifica la ruta e intenta de nuevo.
    pause
    exit /b 1
)

echo.
echo Actualizando archivos de configuracion y launchers (.bat)...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$dir = '%GAME_DIR%'; $exe = Join-Path $dir 'game_scarlett_master.exe'; " ^
    "$files = @('VIctory-NVIDIA\Iniciar_VIctory_NVIDIA_RTX4050.bat', 'VIctory-NVIDIA\Iniciar_VIctory_NVIDIA_FrameGen2x.bat', 'Vice-Tay\Iniciar_ViceTay_Laptop.bat', 'Vice-Tay\Iniciar_ViceTay_SeriesX.bat', 'kelvaroq\Iniciar_GTA6_Directo.bat'); " ^
    "foreach ($f in $files) { if (Test-Path $f) { $c = Get-Content $f -Raw; $c = $c -replace '[A-Za-z]:\\[^''\"]*\\game_scarlett_master\.exe', $exe; $c = $c -replace 'VICTORY_GAME_DIR=[A-Za-z]:\\[^\r\n]*', ('VICTORY_GAME_DIR=' + $dir); Set-Content $f $c -NoNewline } }; " ^
    "$toml = \"[paths]`r`ngame_dir = '$dir'`r`ntest_titles = []`r`n\"; " ^
    "Set-Content 'VIctory-NVIDIA\victory.toml' $toml; Set-Content 'Vice-Tay\victory.toml' $toml;"

echo.
echo [OK] Ruta configurada correctamente a:
echo   %GAME_DIR%
echo.
echo Si tenes tarjeta NVIDIA RTX y vas a usar DLSS / Frame Generation en VIctory-NVIDIA por primera vez,
echo ejecuta tambien: VIctory-NVIDIA\Get-NVIDIA-DLSS.cmd
echo.
pause
