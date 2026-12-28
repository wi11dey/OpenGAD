#!/bin/sh
# Restart with BRL-CAD's tclsh -*- mode: tcl -*- \
    exec "$(dirname "$0")/build/brlcad/bin/tclsh" "$0" "$@"

if {[info commands opendb] eq ""} {
    # Bootstrap into MGED
    unset -nocomplain ::env(DISPLAY)
    exec ./build/brlcad/bin/mged --rcfile [file normalize [info script]] \
        -c -a nu <@stdin >@stdout 2>@stderr
    exit
}

loadtk

wm title . "OpenGAD"
wm geometry . 900x600
wm protocol . WM_DELETE_WINDOW quit

ttk::panedwindow .split -orient horizontal
ttk::frame .split.left -width 220
.split add .split.left

attach -t 0 -n .split.right tkswrast

.split add .split.right -weight 1
pack .split -fill both -expand 1

set faceplate 0

wm deiconify .

# e scene.c
# ae 35 25
# autoview
