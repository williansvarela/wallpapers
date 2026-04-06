#!/bin/bash

WALL_DIR="$HOME/Imagens/wallpaper"
CONFIG_DIR="$HOME/.config/cosmic/com.system76.CosmicBackground/v1"
SCREEN_DP1="$CONFIG_DIR/output.DP-1"
SCREEN_DP2="$CONFIG_DIR/output.DP-2"

# Pick random image
NEW_WALL_1=$(find "$WALL_DIR" -type f -o -type l \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" \) | shuf -n 1)
NEW_WALL_2=$(find -L "$WALL_DIR/portrait" -type f -o -type l \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.jpeg" \) | shuf -n 1)

# Escape path for sed
ESCAPED_PATH_1=$(printf '%s\n' "$NEW_WALL_1" | sed 's/[\/&]/\\&/g')
ESCAPED_PATH_2=$(printf '%s\n' "$NEW_WALL_2" | sed 's/[\/&]/\\&/g')

# Replace the source line
sed -i "s|source: Path(\".*\")|source: Path(\"$ESCAPED_PATH_1\")|g" "$SCREEN_DP1"
sed -i "s|source: Path(\".*\")|source: Path(\"$ESCAPED_PATH_2\")|g" "$SCREEN_DP2"
