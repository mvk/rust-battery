#!/bin/ksh
# OpenBSD battery report for starship-battery testing. Read-only, no root needed.
# Takes about 5 minutes: full on AC -> discharging -> charging.
die() {
    typeset rc="${1}"
    shift
    print -u2 "FATAL: $*"
    exit "${rc}"
}
[[ "$(uname -s)" = "OpenBSD" ]] || die 1 "This script is intended ro run on OpenBSD"
REPORT="${1:-"${PWD}/report.txt"}"
snap() {
    echo "== state: $1"
    sysctl hw.sensors | grep -E 'bat|acpiac|aplsmc'
    echo "apm: $(apm -l -m -a | tr '\n' ' ')"
}

{
    echo "== system"
    uname -srm
    sysctl -n hw.vendor hw.product
    echo "== dmesg"
    dmesg | grep -E '^(acpibat|acpiac|aplsmc|upd)[0-9]' | sed -E 's/serial [^ ]+/serial XXX/'
} >"${REPORT}"
read x?"1/3: keep the charger plugged in, press Enter"
snap "ac-full" >>"${REPORT}"
read x?"2/3: unplug the charger, wait ~60 s, press Enter"
snap "discharging" >>"${REPORT}"
read x?"3/3: plug the charger back in, wait ~30 s, press Enter"
snap "charging" >>"${REPORT}"
echo "done: please send ${REPORT}"
