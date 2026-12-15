#!/usr/bin/env bash

# A small wrapper exports token into env var and starts gh
f="$HOME/.persist/gh-token"
if [ -r "$f" ]; then
  GH_TOKEN="$(cat "$f")"
  export GH_TOKEN
fi
exec /usr/bin/gh "$@"
