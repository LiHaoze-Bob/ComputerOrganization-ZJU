#!/usr/bin/env bash
set -eo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
source ~/Xilinx/Vivado/2023.2/settings64.sh
export DISPLAY=:0 XAUTHORITY=/run/user/1000/gdm/Xauthority XDG_RUNTIME_DIR=/run/user/1000
export DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
cd "$root/results/waves"
for image in "$@"; do
    case $image in base) stage=2;; more) stage=3;; interrupts) stage=4;; esac
    ready="$PWD/$image.$$.ready"
    vivado -mode gui -source "$root/scripts/view_wave.tcl" -tclargs "$stage" "$image" "$ready" > "$image.viewer.log" 2>&1 &
    launcher=$!
    for ((i=0;i<150;i++)); do
        [[ -s $ready ]] && break
        kill -0 "$launcher" || exit 1
        sleep 2
    done
    [[ -s $ready ]]
    viewer=$(cat "$ready")
    for ((i=0;i<30;i++)); do
        win=$(xprop -root _NET_ACTIVE_WINDOW | awk '{print $NF}')
        title=$(xprop -id "$win" WM_NAME)
        owner=$(xprop -id "$win" _NET_WM_PID | awk '{print $NF}')
        if [[ $owner == "$viewer" && $title == *Vivado* ]]; then break; fi
        sleep 1
    done
    [[ $owner == "$viewer" && $title == *Vivado* ]]
    sleep 2
    gnome-screenshot -w -f "$image-full.png"
    kill -TERM "$viewer"
    wait "$launcher" || true
done
