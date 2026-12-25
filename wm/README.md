# wm: labwc

| Carpeta | Contenido |
|---|---|
| `labwc/` | Compositor: atajos, autostart, tema y capturas |
| `waybar/` | Barra superior |
| `rofi/` | Lanzador |
| `gtklock/` | Pantalla de bloqueo |
| `swall/` | Selector de fondos en la terminal |
| `kanshi/` | Perfiles de monitores |
| `systemd/` | Target de sesion que necesitan los portales |

Instalar: `./wm/install.sh` (con `--no-packages` solo copia los archivos).
La instalacion de paquetes usa `dnf`; en otra distro muestra la lista.

Fondo: lo pone `swaybg`. Para cambiarlo, `swall` (arbol de `walls/` con vista previa;
con `SWALL_DIR=ruta swall` usa otra carpeta).

| Atajo | Accion |
|---|---|
| `Super+Enter` | Terminal |
| `Super+P` | Lanzador |
| `Super+Tab` | Cambiar de ventana (de todos los escritorios) |
| `Super+Shift+Tab` | Ventana anterior |
| `Super+Q` | Cerrar ventana |
| `Super+F` | Pantalla completa |
| `Super+S` | Maximizar |
| `Super+Space` | Menu de la ventana |
| `Super+Flechas` | Mover la ventana al borde |
| `Super+Ctrl+Flechas` | Ajustar la ventana a media pantalla |
| `Super+T` | Menu principal |
| `Super+1..0` | Cambiar de escritorio |
| `Super+Shift+1..0` | Enviar la ventana a un escritorio |
| `Super+L` | Bloquear |
| `Super+Escape` | Menu de energia |
| `Super+N` | Luz nocturna (enciende o apaga) |
| `Super+Shift+S` | Captura (Flameshot) |
