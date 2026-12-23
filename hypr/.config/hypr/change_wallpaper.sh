#!/bin/sh
pkill swaybg ; swaybg -i $(find ~/Wallpaper/walls/. -type f | shuf -n1) -m fit &
