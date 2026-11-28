# Guía de Motores y Controles (Teclado + Mouse) — GTA 6 en PC

Todo ha sido configurado, parcheado y compilado a medida para tu hardware:
- **CPU:** 12th Gen Intel Core i7-12650H (10 núcleos físicos / 16 hilos)
- **GPU:** NVIDIA GeForce RTX 4050 Laptop GPU (6 GB GDDR6 VRAM, Shader Model 6.6 + Mesh Shaders + DLSS 3/4 + Frame Gen)
- **RAM:** 32 GB DDR5
- **Carpeta del Juego (Completa):** `C:\Users\pedro\Downloads\TermiTorrent\GTA6.Xbox.v1.0.2.1-CYBERLEEK`

---

## 1. Controles de Teclado y Mouse (Parcheados en `VIctory-NVIDIA` y `Vice-Tay`)

El juego de Xbox originalmente solo escucha al mando (`GameInput`), por lo que compilé ambos motores con un traductor en tiempo real de **Teclado + Mouse → Mando Xbox Series** (con curva de suavizado y compensación de deadzone de `0.14` para la cámara de GTA 6):

| Acción en el Juego | Tecla / Botón de Mouse | Botón de Xbox equivalente |
| :--- | :--- | :--- |
| **Moverse A Pie** *(Modo A Pie)* | **`W` / `A` / `S` / `D`** | Stick Izquierdo (`X` / `Y`) |
| **Conducir Auto** *(Modo Auto)* | **`W`** (Acelerar), **`S`** (Frenar / Marcha atrás), **`A` / `D`** (Doblar) | `RT` (Acelerar), `LT` (Frenar), Stick Izq `X` |
| **Subir / Bajar del Vehículo** *(cambia automático entre Modo A Pie y Auto)* | **`F`** o **`Y`** | Botón **`Y`** + Auto-Switch `WASD` |
| **Cambiar Manualmente entre Modo A Pie y Modo Auto** | **`G`** o **`Bloq Mayús (Caps Lock)`** | Toggle `MODO: A PIE` ↔ `MODO: AUTO` |
| **Freno de Mano (en Auto) / Correr y Saltar (A Pie)** | **`Espacio`** | **`RB`** (en Auto) / **`A`** (A Pie) |
| **Bocina del Auto (en Auto) / Mirar atrás (A Pie)** | **`H`** | **`L3`** (en Auto) / **`R3`** (A Pie) |
| **Inclinar Auto en el aire / Moto (en Auto) o Sigilo (A Pie)** | **`Shift Izq`** (Adelante) / **`Ctrl Izq`** (Atrás) | Stick Izq `Y` (en Auto) / `L3` (A Pie) |
| **Mover la Cámara / Apuntar** | **Mover el Mouse** *(o `I`/`J`/`K`/`L`)* | Stick Derecho |
| **Liberar / Bloquear el Cursor del Mouse** | **`F8`** o **Click Central del Mouse (Rueda)** | Toggle Mouse Capture |
| **Disparar / Golpear** | **Click Izquierdo del Mouse** | Gatillo Derecho (`RT`) |
| **Apuntar con arma** | **Click Derecho del Mouse** | Gatillo Izquierdo (`LT`) |
| **Confirmar en menús** | **`Enter`** | Botón **`A`** |
| **Recargar / Acción secundaria** | **`R`** o **`X`** | Botón **`X`** |
| **Agacharse / Cancelar / Volver** | **`C`** o **`Backspace`** | Botón **`B`** |
| **Rueda de Armas o Radio / Cubrirse** | **`Q`** y **`E`** | **`LB`** y **`RB`** |
| **Cruceta (Teléfono / Radio / Luces)** | **Flechas (`↑` `↓` `←` `→`)** | D-Pad |
| **Pausa / Mapa** | **`Esc`** | Botón `Menu` (`Start`) |
| **Cambiar vista de cámara** | **`Tab`** | Botón `View` (`Select`) |

### Teclas Especiales del Motor:
- **`F1`** *(solo en VIctory-NVIDIA)*: Abre el **Menú interactivo dentro del juego** para cambiar **DLSS**, **Frame Generation (2x)**, límite de FPS, perfil de consola e iluminación en vivo.
- **`F3`**: Muestra/Oculta el panel de estadísticas en pantalla (FPS renderizados, FPS con Frame Generation, VRAM, RAM, CPU y GPU).
- **`F8` o Click de la Rueda del Mouse**: Activa o desactiva la captura del mouse para mover la cámara. *(Si necesitas usar el cursor de Windows fuera de la ventana, presiona `F8` o `Alt+Tab`).*
- **`F11` o `Alt + Enter`**: Pantalla completa (en Vice-Tay).

---

## 2. Los 3 Motores Instalados en `GTAsikesi`

### A. `VIctory-NVIDIA` (El más recomendado para llegar a 30+ FPS en tu RTX 4050)
Basado en `foxhound` + `trustno1-coder/VIctory-NVIDIA` (verificado en PortWatch VI) con las optimizaciones de VRAM de 6 GB (`Resizable BAR`, `INPLACE=2`, `LEVELS_ON_DEMAND=1`) y NVIDIA Streamline v2.14.16 (`DLSS` + `DLSS Frame Generation`).
- **Acceso directo en tu Escritorio:** **`VIctory-NVIDIA GTA 6 (Recomendado)`**
- **En la carpeta [`GTAsikesi\VIctory-NVIDIA`](file:///c:/Users/pedro/OneDrive/Desktop/GTAsikesi/VIctory-NVIDIA):**
  1. **[`Iniciar_VIctory_NVIDIA_RTX4050.bat`](file:///c:/Users/pedro/OneDrive/Desktop/GTAsikesi/VIctory-NVIDIA/Iniciar_VIctory_NVIDIA_RTX4050.bat)**: Perfil Series S + DLSS Balanced + Teclado/Mouse + Optimización de 6 GB VRAM. (Puedes activar Frame Gen 2x cuando quieras tocando **`F1`** dentro del juego).
  2. **[`Iniciar_VIctory_NVIDIA_FrameGen2x.bat`](file:///c:/Users/pedro/OneDrive/Desktop/GTAsikesi/VIctory-NVIDIA/Iniciar_VIctory_NVIDIA_FrameGen2x.bat)**: Arranca directamente con **DLSS Performance + Frame Generation 2x** activado para duplicar los FPS en pantalla.

### B. `Vice-Tay`
Compilado con perfil `diag`, parcheado con el mismo control de **Teclado + Mouse** y configurado con DLSS + perfil `laptop` para 6 GB de VRAM.
- **Acceso directo en tu Escritorio:** **`Vice-Tay GTA 6`**
- **En la carpeta [`GTAsikesi\Vice-Tay`](file:///c:/Users/pedro/OneDrive/Desktop/GTAsikesi/Vice-Tay):**
  - **[`Iniciar_ViceTay_Laptop.bat`](file:///c:/Users/pedro/OneDrive/Desktop/GTAsikesi/Vice-Tay/Iniciar_ViceTay_Laptop.bat)**

### C. `kelvaroq`
- **Acceso directo en tu Escritorio:** **`Kelvaroq GTA 6`**
- **En la carpeta [`GTAsikesi\kelvaroq`](file:///c:/Users/pedro/OneDrive/Desktop/GTAsikesi/kelvaroq):**
  - **[`Kelvaroq.exe`](file:///c:/Users/pedro/OneDrive/Desktop/GTAsikesi/kelvaroq/Kelvaroq.exe)** y **[`Iniciar_GTA6_Directo.bat`](file:///c:/Users/pedro/OneDrive/Desktop/GTAsikesi/kelvaroq/Iniciar_GTA6_Directo.bat)**
