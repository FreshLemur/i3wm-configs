#!/bin/bash

if i3-msg -t get_tree | grep -qi '"title":"[^"]*Telegram[^"]*"'; then
  i3-msg "workspace Telegram"
else
  i3-msg "workspace Telegram; exec flatpak run org.telegram.desktop"
fi
