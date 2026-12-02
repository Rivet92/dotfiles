#!/bin/bash

DIR="$(xdg-user-dir PICTURES)"
mkdir -p "$DIR/Screenshots"

FILE="$DIR/Screenshots/$(date +'%Y-%m-%d_%H-%M-%S').png"

if [ "$1" = "region" ]; then
    geometry=$(slurp) || exit 1
    grim -g "$geometry" - | tee "$FILE" | wl-copy
else
    grim - | tee "$FILE" | wl-copy
fi
