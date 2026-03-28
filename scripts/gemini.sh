#!/bin/bash

if i3-msg -t get_tree | grep -qi '"title":"[^"]*Gemini[^"]*"'; then
  i3-msg "workspace Gemini"
else
  i3-msg "workspace Gemini; exec firefox --new-window https://gemini.google.com/app"
fi
