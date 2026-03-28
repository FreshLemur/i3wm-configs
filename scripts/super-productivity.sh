#!/bin/bash

WORKSPACE="Super productivity"
APP="superproductivity"

WINDOW_COUNT=$(i3-msg -t get_workspaces | jq ".[] | select(.name==\"$WORKSPACE\") | .focused")
EXISTS=$(i3-msg -t get_workspaces | jq ".[] | select(.name==\"$WORKSPACE\")")

if [ -z "$EXISTS" ]; then
  i3-msg "workspace $WORKSPACE; exec $APP"
else
  i3-msg "workspace $WORKSPACE"
fi
