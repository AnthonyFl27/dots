#!/bin/sh
# Menu de energia con rofi. Reiniciar, apagar y salir piden confirmacion.

# Mas compacto que el lanzador y sin barra de busqueda: el alto se ajusta a las opciones
style='window { width: 180px; height: 0; padding: 6px; }
mainbox { children: [ listview ]; }
listview { lines: 5; dynamic: true; scrollbar: false; spacing: 2px; border: 0; padding: 0; }
element { padding: 8px; }'

menu() { # opciones...
    printf '%s\n' "$@" | rofi -dmenu -i -no-custom -theme-str "$style"
}

confirm() { # accion
    [ "$(menu Cancelar "$1")" = "$1" ]
}

case $(menu Bloquear Suspender Salir Reiniciar Apagar) in
    Bloquear) gtklock -d ;;
    Suspender) systemctl suspend ;;
    Salir) confirm Salir && labwc --exit ;;
    Reiniciar) confirm Reiniciar && systemctl reboot ;;
    Apagar) confirm Apagar && systemctl poweroff ;;
esac
