#!/bin/sh

if [ -z "$(pgrep -x swayidle)" ]; then
  exec "swayidle"
else
  killall swayidle
fi
