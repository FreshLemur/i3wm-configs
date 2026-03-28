#!/bin/bash

WORKSPACE="Web"
BROWSER="firefox"

# 1. Отримуємо список вікон на конкретному воркспейсі через i3-msg та jq
# Шукаємо в дереві воркспейс з нашою назвою і рахуємо кількість вузлів (nodes) у ньому
WINDOW_COUNT=$(i3-msg -t get_workspaces | jq ".[] | select(.name==\"$WORKSPACE\") | .focused")

# Перевіряємо, чи взагалі існує цей воркспейс у списку активних
EXISTS=$(i3-msg -t get_workspaces | jq ".[] | select(.name==\"$WORKSPACE\")")

if [ -z "$EXISTS" ]; then
  # Якщо воркспейсу ще немає в списку активних (він порожній)
  i3-msg "workspace $WORKSPACE; exec $BROWSER"
else
  # Якщо воркспейс існує, просто переходимо на нього
  i3-msg "workspace $WORKSPACE"
fi
