#!/bin/sh
# Enciende o apaga la luz nocturna. Temperatura en Kelvin: menor = mas calida.
pkill -x gammastep || exec gammastep -m wayland -P -O 4000
