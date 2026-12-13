#!/bin/sh
printf '\033c\033]0;%s\a' Game Jam Game (mfg gambling)
base_path="$(dirname "$(realpath "$0")")"
"$base_path/Game Jam Game (mfg gambling).x86_64" "$@"
