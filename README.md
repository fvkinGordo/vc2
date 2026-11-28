# 🎮 VC2 — Pack Completo de Motores para GTA 6 en PC (Teclado + Mouse + DLSS / FrameGen)

Este repositorio contiene los **3 motores de traducción/ejecución precompilados (`VIctory-NVIDIA`, `Vice-Tay` y `Kelvaroq`)** junto con el importador de partidas (`save-importer`), ya parcheados para jugar con **Teclado y Mouse** (con Modo A Pie y Modo Auto inteligente) o con **Joystick/Mando**.

> ✅ **LISTO PARA USAR:** Los ejecutables (`victory.exe` y `Kelvaroq.exe`) **ya vienen compilados** dentro del repositorio. No necesitás instalar Rust, Visual Studio ni compilar nada a menos que quieras modificar el código fuente en C++/Rust.

---

## 📋 1. Requisitos Previos en tu PC

Antes de abrir el juego por primera vez, asegurate de tener lo siguiente en Windows 10/11 (64-bit):

1. **Los archivos del juego (Dump de Xbox Series):**
   - Tenés que tener la carpeta del juego descomprimida en tu disco (preferiblemente en un **SSD NVMe**).
   - Dentro de esa carpeta tiene que estar el ejecutable principal: **`game_scarlett_master.exe`**.
2. **Drivers de Placa de Video actualizados:**
   - **NVIDIA:** GeForce Game Ready Driver actualizado (necesario para DirectX 12 Agility SDK, Shader Model 6.6, Mesh Shaders, DLSS y Frame Generation).
   - **AMD:** Adrenalin Edition actualizado.
3. **Configuración de Windows recomendada (Importante para placas de 6 GB / 8 GB de VRAM o 16 GB / 32 GB de RAM):**
   - **Programación de GPU acelerada por hardware (HAGS):** Activada en *Configuración de Windows → Sistema → Pantalla → Gráficos → Configuración de gráficos* (Obligatorio si querés usar **DLSS Frame Generation 2x** en placas RTX serie 40/50).
   - **Archivo de paginación (Memoria Virtual):** Dejarlo en **"Administrado por el sistema"** en un disco SSD con al menos 25-30 GB libres (el juego consume bastante memoria virtual al cargar el mundo).
   - **Resizable BAR (ReBAR):** Si tu BIOS lo permite, tenerlo activado mejora mucho el uso de VRAM.

---

## ⚙️ 2. Configuración Inicial Paso a Paso (Solo la primera vez)

### Paso 1: Descargar este repositorio
- Podés clonarlo con Git:
  ```bash
  git clone https://github.com/fvkinGordo/vc2.git
  ```
- O descargarlo directamente en ZIP desde acá: **[Descargar vc2-main.zip](https://github.com/fvkinGordo/vc2/archive/refs/heads/main.zip)** y descomprimirlo en cualquier carpeta (por ejemplo, en el Escritorio).

---

### Paso 2: Configurar la ruta donde tenés instalado GTA 6
Los motores necesitan saber en qué carpeta de tu PC está `game_scarlett_master.exe`. Tenés **dos formas** de configurarlo (elegí la que prefieras):

#### Opción A (Automática — Recomendada):
1. En la carpeta principal de este proyecto, hacé doble click en:
   👉 **[`Configurar_Ruta_Juego.bat`](./Configurar_Ruta_Juego.bat)**
2. Se abrirá una ventana negra pidiéndote la ruta de la carpeta de tu juego.
3. Copiá y pegá la ruta de la carpeta donde tenés `game_scarlett_master.exe` (por ejemplo: `D:\Juegos\GTA6.Xbox.v1.0.2.1-CYBERLEEK`) y presioná **Enter**.
4. ¡Listo! El script actualiza automáticamente todos los archivos `.bat` y `victory.toml` por vos.

#### Opción B (Manual — Si preferís editarlo a mano):
Si querés cambiar la ruta manualmente, reemplazá la ruta `C:\Users\pedro\Downloads\TermiTorrent\GTA6.Xbox.v1.0.2.1-CYBERLEEK` por la tuya en:
1. `VIctory-NVIDIA\victory.toml` y `Vice-Tay\victory.toml` (en la línea `game_dir = '...'`).
2. El archivo `.bat` que vayas a usar para arrancar (por ejemplo `VIctory-NVIDIA\Iniciar_VIctory_NVIDIA_RTX4050.bat`, cambiando el parámetro `-Exe 'TU_RUTA\game_scarlett_master.exe'`).

---

### Paso 3: Descargar las librerías oficiales de NVIDIA DLSS y Frame Generation *(Solo usuarios con GPU NVIDIA RTX)*
Por políticas de licencia de GitHub/NVIDIA, las DLLs de NVIDIA Streamline (~70 MB) se descargan aparte con un script oficial incluido:
1. Entrá a la carpeta **`VIctory-NVIDIA`**.
2. Hacé doble click en:
   👉 **`Get-NVIDIA-DLSS.cmd`**
3. Esperá unos segundos a que descargue `nvngx_dlss.dll`, `nvngx_dlssg.dll` y las librerías `sl.*.dll` dentro de `VIctory-NVIDIA\nvidia-sdk\Streamline\bin\x64`.
   *(Si no hacés este paso o tenés placa AMD, el juego abre igual usando el escalador nativo del juego sin DLSS).*

---

## 🚀 3. Cómo Abrir el Juego (¿Qué motor y launcher elegir?)

IMPORTANTE: **Ejecutá siempre los `.bat` con doble click normal (NO como Administrador)**, para que el caché de shaders de DirectX y los ajustes se guarden correctamente en tu usuario.

### 🥇 Opción 1: `VIctory-NVIDIA` (El más recomendado y rápido para placas NVIDIA RTX)
Ubicado en la carpeta **[`VIctory-NVIDIA/`](./VIctory-NVIDIA)**. Incluye menú interactivo dentro del juego con **`F1`**, soporte para **DLSS Super Resolution**, **DLSS Frame Generation 2x** y optimización de VRAM para GPUs de 6 GB / 8 GB / 12 GB+.

Tenés 2 launchers listos:
1. **`Iniciar_VIctory_NVIDIA_RTX4050.bat`** *(Recomendado para empezar)*:
   - Inicia en perfil **Xbox Series S** (más liviano en VRAM y más FPS) con **DLSS Performance**, límite de 60 FPS, optimización para 6 GB de VRAM y controles de Teclado + Mouse activos.
   - Una vez dentro del juego, podés tocar **`F1`** en cualquier momento para activar Frame Generation 2x o cambiar la calidad de DLSS en vivo.
2. **`Iniciar_VIctory_NVIDIA_FrameGen2x.bat`**:
   - Inicia directamente con **DLSS Performance + Frame Generation 2x activado**, duplicando la fluidez de cuadros en pantalla (requiere RTX serie 40 o 50 con HAGS activado en Windows).

> 💡 **¿Tenés una placa NVIDIA con 8 GB, 12 GB o 16 GB de VRAM (ej. RTX 3060 12GB, 4060, 4070, 4080)?**
> Podés usar el launcher original **`Play-VIctory.cmd`** o **`PLAY_FRAMEGEN.cmd`**, o bien abrir el menú **`F1`** dentro del juego y cambiar:
> - **Console:** de `Series S` a `Series X` (mayor resolución base y distancia de dibujado).
> - **DLSS:** de `Performance` a `Balanced` o `Quality`.

---

### 🥈 Opción 2: `Vice-Tay` (Ideal para comparar rendimiento o placas AMD / Laptops)
Ubicado en la carpeta **[`Vice-Tay/`](./Vice-Tay)**. También tiene el parche completo de Teclado + Mouse y traducción anticipada de shaders.
- **`Iniciar_ViceTay_Laptop.bat`**: Configurado con `-Console series-s -Machine laptop -Dlss performance -Windowed` y límites seguros de VRAM/RAM para que cargue el mundo sin saturar placas de 6 GB.
- **`Iniciar_ViceTay_SeriesX.bat`**: Para probar el perfil gráfico de Xbox Series X.
- *(Nota: La primera vez que abras `Vice-Tay`, si tu caché de shaders tiene menos de 1.000 shaders, traducirá los shaders en la consola antes de abrir la ventana del juego. Toma unos minutos solo la primera vez).*

---

### 🥉 Opción 3: `Kelvaroq`
Ubicado en la carpeta **[`kelvaroq/`](./kelvaroq)**.
- Podés abrir **`Kelvaroq.exe`** (interfaz gráfica donde seleccionás el ejecutable del juego y le das a *Launch*) o ejecutar **`Iniciar_GTA6_Directo.bat`**.

---

## 🕹️ 4. Guía Completa de Controles (Teclado y Mouse)

El juego original de Xbox solo reconoce mando (`GameInput`). Los motores **`VIctory-NVIDIA`** y **`Vice-Tay`** en este repositorio tienen compilado un traductor de **Teclado + Mouse → Mando Xbox Series** con dos modos inteligentes para que puedas usar **`W/A/S/D` tanto para caminar como para manejar vehículos**:

- 🚶 **`[MODO: A PIE]`**: `W/A/S/D` mueve al personaje (Stick Izquierdo).
- 🚗 **`[MODO: AUTO]`**: `W` acelera progresivamente (`RT`), `S` frena y da marcha atrás (`LT`), `A/D` dobla la dirección (Stick Izquierdo), `Espacio` es freno de mano (`RB`) y `H` toca bocina (`L3`).

> 🔄 **¿Cómo cambia entre Modo A Pie y Modo Auto?**
> - **Automáticamente:** Cada vez que presionás **`F`** o **`Y`** para subir o bajar de un auto.
> - **Manualmente:** Si en algún momento presionaste `F` lejos de un auto o en una cinemática y querés alternar el modo a mano, tocá **`G`** o **`Bloq Mayús` (`Caps Lock`)**.
> - Podés ver en qué modo estás en todo momento en la **barra de título de la ventana** o en el panel de **`F3`** (`[MODO: A PIE]` o `[MODO: AUTO]`).

### Tabla de Controles:

| Acción en el Juego | Tecla / Botón de Mouse | Botón de Xbox equivalente |
| :--- | :--- | :--- |
| **Caminar / Moverse** *(en Modo A Pie)* | **`W` / `A` / `S` / `D`** | Stick Izquierdo (`X` / `Y`) |
| **Manejar Vehículo** *(en Modo Auto)* | **`W`** (Acelerar), **`S`** (Frenar/Reversa), **`A` / `D`** (Doblar) | `RT` (Acelerar), `LT` (Frenar), Stick Izq `X` |
| **Subir / Bajar del Vehículo** *(cambia de modo auto.)* | **`F`** o **`Y`** | Botón **`Y`** + Cambio Automático A Pie/Auto |
| **Cambiar Manualmente Modo A Pie ↔ Modo Auto** | **`G`** o **`Bloq Mayús` (`Caps Lock`)** | Alterna `MODO: A PIE` ↔ `MODO: AUTO` |
| **Correr / Saltar (A Pie) o Freno de Mano (en Auto)** | **`Espacio`** | Botón **`A`** (A Pie) / **`RB`** (en Auto) |
| **Mirar atrás (A Pie) o Bocina (en Auto)** | **`H`** (también **`V`** para mirar atrás) | **`R3`** (A Pie) / **`L3`** (en Auto) |
| **Sigilo (A Pie) o Inclinar Auto/Moto (en Auto)** | **`Shift Izq`** (Adelante) / **`Ctrl Izq`** (Atrás) | **`L3`** (A Pie) / Stick Izq `Y` (en Auto) |
| **Mover la Cámara / Apuntar** | **Mover el Mouse** *(o `I`/`J`/`K`/`L`)* | Stick Derecho |
| **Liberar / Bloquear el Cursor del Mouse** | **`F8`** o **Click Central del Mouse (Rueda)** | Captura / Libera el cursor de Windows |
| **Disparar / Golpear** | **Click Izquierdo del Mouse** | Gatillo Derecho (`RT`) |
| **Apuntar con arma** | **Click Derecho del Mouse** | Gatillo Izquierdo (`LT`) |
| **Confirmar en menús** | **`Enter`** | Botón **`A`** |
| **Recargar / Acción secundaria** | **`R`** o **`X`** | Botón **`X`** |
| **Agacharse / Cancelar / Volver en menús** | **`C`** o **`Backspace`** | Botón **`B`** |
| **Rueda de Armas o Radio / Cubrirse** | **`Q`** y **`E`** | **`LB`** y **`RB`** |
| **Cruceta (Teléfono ↑ / Radio / Luces)** | **Flechas (`↑` `↓` `←` `→`)** | D-Pad |
| **Pausa / Mapa** | **`Esc`** | Botón `Menu` (`Start`) |
| **Cambiar vista de cámara** | **`Tab`** | Botón `View` (`Select`) |

---

## 🛠️ 5. Teclas Especiales del Motor y Ajustes en Vivo

Mientras estás jugando, tenés estas teclas de control del motor:

- **`F1`** *(en `VIctory-NVIDIA`)*: Abre el **Menú Interactivo de Configuración** dentro del juego.
  - Usá las **Flechas Arriba/Abajo (`↑`/`↓`)** para elegir una opción, **Izquierda/Derecha (`←`/`→`)** para cambiar el valor y **`Enter`** para aplicarlo.
  - Desde ahí podés cambiar:
    - **Console:** `Series S` (más FPS, menor uso de VRAM) o `Series X` (mayor calidad visual).
    - **DLSS:** `Off`, `DLAA`, `Quality`, `Balanced`, `Performance`.
    - **Frame Generation:** `Off`, `2x` (o más en serie 50).
    - **FPS Limit:** `30`, `60`, `120`, `Uncapped`.
  - *(Lo que guardes en el menú `F1` se escribe en `VIctory-NVIDIA\victory-settings.txt`. El launcher `Iniciar_VIctory_NVIDIA_RTX4050.bat` borra ese archivo al arrancar para garantizar siempre los ajustes seguros de 6 GB VRAM; si querés que tus cambios de `F1` queden guardados para próximos arranques, sacá la línea `del /q "victory-settings.txt"` del `.bat`).*
- **`F3`**: Muestra u oculta el **Panel de Rendimiento (HUD)** arriba a la izquierda (muestra FPS reales, FPS con FrameGen, uso de VRAM, uso de RAM y si estás en `MODO: A PIE` o `MODO: AUTO`).
- **`F8`** o **Click de la Rueda del Mouse**: Libera o vuelve a capturar el cursor del mouse. Útil si querés mover el mouse a otra ventana sin cerrar el juego.
- **`F11`** o **`Alt + Enter`** *(en `Vice-Tay`)*: Alterna entre Modo Ventana y Pantalla Completa.

---

## 🔧 6. Cómo Ajustar el Rendimiento según tu PC (Troubleshooting)

Si tenés una PC distinta a una Laptop con RTX 4050 (6 GB VRAM) + 32 GB RAM, podés ajustar los parámetros abriendo el archivo `.bat` con el Bloc de Notas:

1. **¿Cómo cambiar la Sensibilidad del Mouse?**
   - En el archivo `.bat`, buscá `VICTORY_MOUSE_SENS='1.0'`.
   - Subilo a `'1.5'` o `'2.0'` si querés la cámara más rápida, o bajalo a `'0.7'` si la sentís muy rápida.
2. **¿Querés jugar con Joystick / Mando de Xbox o PS5 (DS4Windows) en vez de Mouse?**
   - Si conectás un mando compatible con XInput/GameInput, funciona directamente al mismo tiempo que el teclado.
   - Si no querés que el motor capture el cursor del mouse al abrir el juego, presioná **`F8`** o cambiá `VICTORY_MOUSE_AUTO='0'` en el `.bat`.
3. **¿El juego se cierra al cargar el mundo por falta de RAM o VRAM?**
   - Asegurate de usar el perfil **Series S** (`-SeriesS` en `VIctory-NVIDIA` o `-Console series-s` en `Vice-Tay`).
   - Asegurate de tener el **archivo de paginación de Windows** activado en automático en un SSD con al menos 30 GB libres.
   - Si tu placa tiene solo **6 GB de VRAM** y activás Frame Generation 2x, usá **`Iniciar_VIctory_NVIDIA_FrameGen2x.bat`** que reduce ligeramente el presupuesto de texturas (`VICTORY_TEXTURE_ROOM_PERCENT='88'` y `VICTORY_MEMORY_CARD_MB='1024'`) para dejarle espacio en VRAM al generador de cuadros de DLSS.
4. **¿Dónde se guardan los logs si hay algún error?**
   - Todos los registros de ejecución se guardan automáticamente en:
     `%LOCALAPPDATA%\victory\logs` (podés pegar esa ruta en el Explorador de Windows).
   - El caché de shaders traducidos se guarda en:
     `%LOCALAPPDATA%\victory\cache`

---

## 💾 7. Importar Partidas Guardadas (`save-importer`)

En la carpeta **[`save-importer/`](./save-importer)** tenés la herramienta para convertir e importar saves (por ejemplo, el save al 70% incluido en `save-importer/examples/company-cars-70pct`). Consultá **[`save-importer/README.md`](./save-importer/README.md)** para ver los pasos de uso de `Import-PS5Save.bat` si necesitás cargar una partida específica.
