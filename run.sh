#!/bin/bash

WALL_DIR="${1:-$HOME/Imagens/wallpaper}"

stow -t "$WALL_DIR" images
stow scripts
