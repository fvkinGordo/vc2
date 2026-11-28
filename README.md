# VC2 — Pack de Motores para GTA 6 en PC (Teclado + Mouse + DLSS / FrameGen)

Este repositorio incluye los **3 motores precompilados y parcheados** con traducción de **Teclado + Mouse a Mando Xbox** en tiempo real, más la herramienta para importar partidas guardadas (`save-importer`).

> **No necesitás instalar Rust ni compilar nada**: los ejecutables (`victory.exe` y `Kelvaroq.exe`) ya están compilados y listos para usar.

---

## 🚀 Cómo instalar y jugar (Para tu amigo)

1. **Clonar o descargar** este repositorio.
2. Ejecutar **[`Configurar_Ruta_Juego.bat`](./Configurar_Ruta_Juego.bat)** y pegar la ruta de la carpeta donde está descargado el juego (la carpeta que contiene `game_scarlett_master.exe`).
3. *(Solo la primera vez para GPUs NVIDIA)* Entrar a la carpeta **`VIctory-NVIDIA`** y ejecutar **`Get-NVIDIA-DLSS.cmd`** (descarga los ~70 MB oficiales de NVIDIA Streamline para habilitar DLSS y Frame Generation 2x).
4. Iniciar el juego desde cualquiera de los launchers:
   - **Recomendado (NVIDIA RTX):** `VIctory-NVIDIA\Iniciar_VIctory_NVIDIA_RTX4050.bat` o `VIctory-NVIDIA\Iniciar_VIctory_NVIDIA_FrameGen2x.bat`
   - **Alternativa 1:** `Vice-Tay\Iniciar_ViceTay_Laptop.bat`
   - **Alternativa 2:** `kelvaroq\Iniciar_GTA6_Directo.bat`

---

## 🎮 Controles de Teclado y Mouse

Consultá la guía completa en **[`CONTROLES_Y_GUIA.md`](./CONTROLES_Y_GUIA.md)**.

| Acción en el Juego | Tecla / Botón de Mouse | Botón de Xbox equivalente |
| :--- | :--- | :--- |
| **Moverse A Pie** | **`W` / `A` / `S` / `D`** | Stick Izquierdo |
| **Conducir en Modo Auto** | **`W`** (Acelerar `RT`), **`S`** (Frenar/Reversa `LT`), **`A`/`D`** (Doblar), **`Espacio`** (Freno de mano `RB`), **`H`** (Bocina `L3`) | Gatillos + Stick Izq |
| **Subir / Bajar del Auto (Cambia Modo Auto/A Pie)** | **`F`** o **`Y`** | Botón **`Y`** + Toggle Modo Auto |
| **Cambiar Manualmente Modo A Pie ↔ Modo Auto** | **`G`** o **`Bloq Mayús` (`Caps Lock`)** | Toggle Modo Conducción |
| **Mover la Cámara / Apuntar** | **Mover el Mouse** *(o `I`/`J`/`K`/`L`)* | Stick Derecho |
| **Liberar / Bloquear el Cursor del Mouse** | **`F8`** o **Click Central del Mouse (Rueda)** | Toggle Mouse Capture |
| **Disparar / Acelerar con Mouse** | **Click Izquierdo del Mouse** | Gatillo Derecho (`RT`) |
| **Apuntar con arma / Frenar con Mouse** | **Click Derecho del Mouse** | Gatillo Izquierdo (`LT`) |
| **Correr / Saltar / Confirmar en menús** | **`Espacio`** *(a pie)* o **`Enter`** | Botón **`A`** |
| **Recargar / Acción secundaria** | **`R`** o **`X`** | Botón **`X`** |
| **Agacharse / Cancelar / Volver** | **`C`** o **`Backspace`** | Botón **`B`** |
| **Rueda de Armas / Cubrirse** | **`Q`** y **`E`** | **`LB`** y **`RB`** |
| **Sigilo (L3) / Mirar atrás (R3)** | **`Shift Izq`** o **`Ctrl Izq`** (`L3` a pie / inclinar en auto) / **`V`** (`R3`) | `L3` / `R3` |
| **Cruceta (Teléfono / Radio / Luces)** | **Flechas (`↑` `↓` `←` `→`)** | D-Pad |
| **Pausa / Mapa** | **`Esc`** | Botón `Menu` (`Start`) |
| **Cambiar vista de cámara** | **`Tab`** | Botón `View` (`Select`) |
| **Menú interactivo (DLSS / FrameGen / FPS)** | **`F1`** *(en VIctory-NVIDIA)* | Overlay de Ajustes |
| **Estadísticas, FPS y Modo Actual en pantalla** | **`F3`** | Overlay de Rendimiento |
