#!/bin/bash
# pip.sh             start Pip, or call it out now (ending any snooze) when it is already running
# pip.sh snooze [N]  hide Pip for N minutes (default 60), or `snooze tomorrow`
# pip.sh interval MIN MAX  seconds hidden between visits (snapped to the menu's steps)
# pip.sh quit        stop Pip
# Uses the mantle binaries in ./bin if present, else the installed `mantle`.
dir=$(cd "$(dirname "$(readlink -f "$0")")" && pwd)
mantle=$dir/bin/mantle
[ -x "$mantle" ] || mantle=mantle
export PIP_MANTLE=$mantle
running() { "$mantle" list 2>/dev/null | awk -v d="$dir" '$NF == d { found = 1 } END { exit !found }'; }
case "${1:-}" in
    quit)   running && exec "$mantle" -c "$dir" stop; exit 0 ;;
    snooze) running && exec "$mantle" -c "$dir" call snooze "${2:-60}"; exit 0 ;;
    interval) [ -n "${2:-}" ] || { echo "usage: pip.sh interval MIN [MAX]" >&2; exit 2; }
            running || { echo "Pip is not running" >&2; exit 1; }
            exec "$mantle" -c "$dir" call interval "$2" "${3:-$2}" ;;
    "")     running && exec "$mantle" -c "$dir" set mascot_present true
            # Launching from the menu means "I want Pip": start it, then end any saved snooze.
            "$mantle" -c "$dir" -d >/dev/null || exit 1
            for _ in $(seq 40); do "$mantle" -c "$dir" call wake >/dev/null 2>&1 && exit 0; sleep 0.25; done ;;
    *)      echo "usage: pip.sh [snooze [MINUTES|tomorrow] | interval MIN [MAX] | quit]" >&2; exit 2 ;;
esac
