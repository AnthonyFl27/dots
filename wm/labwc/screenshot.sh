#!/bin/sh
# Captura con Flameshot: la guarda y la copia al portapapeles.
dir="$(xdg-user-dir PICTURES 2>/dev/null || echo "$HOME/Pictures")/capturas"
mkdir -p "$dir"
file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"
flameshot gui --raw > "$file" # Esc cancela y deja el archivo vacio
if [ -s "$file" ]; then
    wl-copy --type image/png < "$file"
else
    rm -f "$file"
fi
