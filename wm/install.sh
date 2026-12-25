#!/bin/sh
# Instala labwc y copia estos dotfiles. Uso: ./install.sh [--no-packages]
# Los archivos que ya existan y sean distintos se guardan como <archivo>.bak
set -eu
dir=$(cd "$(dirname "$0")" && pwd)
conf=${XDG_CONFIG_HOME:-$HOME/.config}
pkgs="labwc labwc-session waybar swaybg gtklock swayidle wlopm rofi alacritty
grim flameshot wl-clipboard xdg-user-dirs brightnessctl ImageMagick pavucontrol pulseaudio-utils
wireplumber kanshi gammastep wlr-randr xdg-desktop-portal-wlr polkit-kde jetbrains-mono-fonts curl unzip NetworkManager-tui"

if [ "${1:-}" != --no-packages ]; then
    if command -v dnf >/dev/null; then
        sudo dnf install $pkgs
    else
        echo "Sin dnf: instala a mano el equivalente de: $pkgs" >&2
    fi
fi

copy() { # origen destino
    mkdir -p "$(dirname "$2")"
    if [ -f "$2" ] && ! cmp -s "$1" "$2"; then cp "$2" "$2.bak"; fi
    cp "$1" "$2"
}

for f in "$dir"/labwc/* "$dir"/waybar/* "$dir"/rofi/* "$dir"/gtklock/* "$dir"/kanshi/*; do
    copy "$f" "$conf/${f#"$dir"/}"
done
copy "$dir/systemd/user/labwc-session.target" "$conf/systemd/user/labwc-session.target"
# Para que systemd vea el target nuevo sin reiniciar
systemctl --user daemon-reload 2>/dev/null || true
# No pisar el fondo que ya hayas elegido
[ -f "$conf/labwc/wallpaper.png" ] || copy "$dir/../walls/29-branches.png" "$conf/labwc/wallpaper.png"

# swall (selector de fondos) como enlace, para que encuentre walls/ en el repo
mkdir -p "$HOME/.local/bin"
ln -sfn "$dir/swall/swall" "$HOME/.local/bin/swall"

# Iosevka (rofi y waybar) no esta en los repositorios de Fedora
if ! fc-list : family | grep -q '^Iosevka'; then
    url=$(curl -fsSL https://api.github.com/repos/be5invis/Iosevka/releases/latest |
        grep -o 'https://[^"]*/PkgTTC-Iosevka-[0-9.]*\.zip' | head -n 1)
    tmp=$(mktemp -d)
    curl -fL -o "$tmp/iosevka.zip" "$url"
    mkdir -p "$HOME/.local/share/fonts"
    unzip -oq "$tmp/iosevka.zip" -d "$HOME/.local/share/fonts"
    rm -rf "$tmp"
    fc-cache -f
fi

echo "Listo. Cierra sesion y entra en labwc."
