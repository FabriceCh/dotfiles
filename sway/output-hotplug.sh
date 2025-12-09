#!/usr/bin/env bash

# names of outputs
INTERNAL="eDP-1"
EXTERNAL="DP-5"

swaymsg -t subscribe '["output"]' | while read -r event; do
    # check if external monitor exists and is active
    if swaymsg -t get_outputs | grep -q "\"name\": \"$EXTERNAL\""; then
        # External monitor present → turn off laptop screen
        swaymsg output "$INTERNAL" disable
        swaymsg output "$EXTERNAL" enable
    else
        # External monitor absent → turn laptop screen back on
        swaymsg output "$INTERNAL" enable
    fi
done

