#!/bin/bash

# Ruta de tu carpeta de wallpapers
WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

# Tiempo de espera entre cambios (ejemplo: 5m = 5 minutos, 30s = 30 segundos)
INTERVAL="40m"

while true; do
    # Selecciona un wallpaper al azar de la carpeta
    WALLPAPER=$(find "$WALLPAPER_DIR" -type f \( -name "*.png" -o -name "*.jpg" -o -name "*.jpeg" -o -name "*.webp" \) | shuf -n 1)

    if [ -n "$WALLPAPER" ]; then
        # Precargar el nuevo wallpaper
        hyprctl hyprpaper preload "$WALLPAPER"
        
        # Aplicarlo a todos los monitores
        hyprctl hyprpaper wallpaper ",$WALLPAPER"
        
        # Esperar un segundo para asegurar el cambio y limpiar la caché anterior
        sleep 1
        hyprctl hyprpaper unload all
    fi

    # Esperar el intervalo de tiempo antes de cambiar otra vez
    sleep $INTERVAL
done
