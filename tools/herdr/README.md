#### Herdr config
Configuración de Herdr (app de escritorio): atajos, ajustes, layout `paradise`, tema y mods propios (`my-*`).

Instalar Herdr y abrirlo una vez (crea `~/.config/herdr-app`), luego copiar:
```
cp -vr herdr/{keys.json,settings.json,layouts,themes,mods} ~/.config/herdr-app/
```
Los cambios se aplican en vivo. Los mods y layouts que trae Herdr no se incluyen: los regenera la app.

Mods propios extra: `ask-close*` / `ask-quit` (confirmación al cerrar pane/tab/salir, teclas `ctrl-alt-x`, `ctrl-shift-w`, `ctrl-shift-q`) y `quiet-hours` (modo quiet con tablero de agentes, basado en curfew-herdr/quiet-hours, Apache-2.0). `quiet-hours` necesita `node` >= 18.


Mods añadidos después: `my-tools` (flecha ▾ de la barra de pestañas con Quiet mode, Files, Changes y Ports), `my-changes` (clon de `changes` con botón ✕ para cerrar el panel), `file-explorer` (de [herdr-powertools](https://github.com/stefanoginella/herdr-powertools), Apache-2.0; iconos simples en vez de Material, y papelera en Linux con `gio trash`) y `live-ports` (de [herdr-mods](https://github.com/VladTemp27/herdr-mods), Apache-2.0). `file-explorer` usa `cmd-z` para deshacer (ya en `keys.json`). Un clic en un archivo abre una preview de solo lectura en el panel (Markdown renderizado, con botón Source/Rendered; el resto con resaltado de sintaxis); el doble clic lo abre con la app del sistema.
