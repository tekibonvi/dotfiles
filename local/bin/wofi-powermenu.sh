#!/bin/bash

# Opciones que se van a mostrar en Wofi
opciones="󰐥 Apagar\n󰜉 Reiniciar\n󰤄 Suspender\n󰈆 Cerrar Sesión"

# Ejecutamos wofi en modo dmenu (menú de selección) y guardamos la elección
eleccion=$(echo -e "$opciones" | wofi --dmenu --prompt "Acción del sistema:" --width 300 --height 220)

# Ejecutamos el comando de acuerdo a lo elegido
case "$eleccion" in
    *Apagar)
        systemctl poweroff
        ;;
    *Reiniciar)
        systemctl reboot
        ;;
    *Suspender)
        systemctl suspend
        ;;
    *"Cerrar Sesión")
        hyprctl dispatch exit
        ;;
esac
