# Kitty Shader - Cursor-trail-glitch - Djxs4n

## Preview 
![Imagen de glitchs](https://i.pinimg.com/736x/2a/66/43/2a66439d50e7e3c8b2f45b7f34c140a2.jpg)

- **Video demo (movimiento + reposo):** 

<video controls src="./kitty-themes/kitty_glitch.mp4" title="Title"></video>


- **Uso en Neovim / terminal:** 


---

## Características

- **Acotado por SDF al cursor y su rastro:** no aplica post-procesado global sobre toda la pantalla ni interfiere con la lectura de código.
- **Estética glitch por capas:**
  - Cuerpo oscuro fragmentado en bandas horizontales escalonadas (`#0A0C21`).
  - Bordes cromáticos desfasados en **Cyan** (`#00FFFF`) y **Magenta** (`#E503A2`).
  - Tiras horizontales salientes y micro-partículas pixeladas en los bordes.
- **Dos estados:**
  - **En movimiento:** rastro glitch completo siguiendo la trayectoria del cursor.
  - **En reposo:** micro-partículas mínimas pulsando alrededor del cursor al ritmo del parpadeo.
- **Totalmente tuneable** desde `cursor-trail-glitch.pipeline` mediante `var` sin tocar el código del shader.

---

## Requisitos

- **Kitty `>= 0.49.0`** (soporte oficial de `custom_shaders` y compilador `slangc`).

---

## Instalación

1. Copia los archivos del shader en tu carpeta de shaders de Kitty:

```sh
mkdir -p ~/.config/kitty/shaders

cp shaders/cursor-trail-glitch.slang shaders/cursor-trail-glitch.pipeline ~/.config/kitty/shaders/

2. Añade (o ajusta) estas líneas en ~/.config/kitty/kitty.conf:

# Activar el cursor trail (necesario para que el shader reciba la geometría)
cursor_trail 10
cursor_trail_decay 0.3 4.0
cursor_trail_start_threshold 0

# Cargar el shader glitch
custom_shaders cursor-trail-glitch

# Opcional (configuración usada en las demos)
cursor_shape beam
cursor_blink_interval 0.5
3. Recarga la configuración con Ctrl+Shift+F5 o abre una nueva instancia de Kitty.
```
--- 

Personalización rápida
Puedes ajustar cualquier constante sin modificar .slang descomentando o añadiendo directivas var dentro de shaders/cursor-trail-glitch.pipeline:

```sh
startgroup
    animation_start cursor-trail-move | os-window-focus-in | user-activity
    animation_stop os-window-focus-out
    animation_step 16
    shaders cursor-trail-glitch

    var float DURATION 0.35
    var float SLICE_SHIFT 11.0
    var float BAR_REACH 24.0
    var float IDLE_RADIUS 10.0
endgroup
```
---

|     Parametros       |Por Defecto|Descripcion|
|----------------------|------------|-----------|
| DURATION             |    0.35    | Duracion del efecto glitch tras cada movimiento en segundos|
| BOX_PAD_X / BOX_PAD_Y| 7.0 / 2.0  | Margen alerdedor dle cursor (beam o block) |
| TRAIL_RADIUS         |     5.0    | Grosor de la colita en saltos largos|
| BAND_HEIGHT          |     8.0    | Altura en pixeles ed cada banda horizontal despalzada|
| SLICE_SHIFTH         |     11.0   | Desplazamiento laterlan maximo de las bandas|
| RGB_SPLIT_PX         |     4.5    | separacion en pixeles de los bordes Cyan y Magenta |
| DARK_OPACITY         |     0.90	  | Opacidad del cuerpo oscuro central (COL_DARK).|
|BAR_HEIGHT / BAR_REACH	|2.5 / 24.0	|Grosor y alcance de las tiras horizontales salientes.|
|PARTICLE_SIZE	         |      3.0	  |Tamaño en píxeles de las micro-partículas del rastro.|
|IDLE_RADIUS / IDLE_SIZE |  10.0 / 2.5|	Radio y tamaño de las partículas en reposo.|
|BLINK_PERIOD	         |    1.0	      |Ciclo del pulso en reposo (recomendado 2 × cursor_blink_interval).|
---

## Notas técnicas
- En Kitty 0.49.x, las coordenadas cursor_trail_edge solo permanecen activas mientras dura cursor_trail_decay. Por eso se recomienda un valor como cursor_trail_decay 0.3 4.0: mantiene activas las partículas en reposo ~4 segundos tras detenerte y luego se apagan limpiamente sin afectar el rendimiento.
- El shader pausa automáticamente su bucle cuando la ventana de Kitty pierde el foco (os-window-focus-out).

---

Licencia
Distribuido bajo la licencia incluida en LICENCE.MD.
Creado por Djxs4n.

---
