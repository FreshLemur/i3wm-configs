#!/bin/bash

# Шлях до вашої папки зі шпалерами
WALLPAPER_DIR="$HOME/Pictures/Wallpapers"

while true; do
    # Вибираємо випадкове зображення з папки та встановлюємо його
    feh --bg-fill --randomize "$WALLPAPER_DIR"/*
    
    # Чекаємо 10 хвилин (600 секунд)
    sleep 600
done
