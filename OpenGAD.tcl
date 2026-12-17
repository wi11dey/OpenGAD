#!/bin/sh
# Restart with BRL-CAD's tclsh \
    exec "$(dirname "$0")/build/brlcad/bin/tclsh" "$0" "$@"

if {[info commands opendb] eq ""} {
    # Bootstrap into MGED
    unset -nocomplain ::env(DISPLAY)
    exec ./build/brlcad/bin/mged --rcfile [file normalize [info script]] \
        -a nu -r build/brlcad/share/db/traffic_light.g \
        <@stdin >@stdout 2>@stderr
    exit
}

attach tkswrast
wm title [winfo toplevel [winset]] "OpenGAD"
set faceplate 0
e scene.c
ae 35 25
autoview
