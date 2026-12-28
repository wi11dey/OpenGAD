#!/bin/sh
# Restart with BRL-CAD's tclsh -*- mode: tcl -*- \
    exec "$(dirname "$0")/build/brlcad/bin/tclsh" "$0" "$@"

set script [file normalize [info script]]

if {[info commands opendb] eq ""} {
    # Bootstrap into MGED
    unset -nocomplain ::env(DISPLAY)
    exec [file join [file dirname $script] build brlcad bin mged] --rcfile $script -c -a nu <@stdin >@stdout 2>@stderr
    exit
}

loadtk
lappend auto_path [file join [file dirname $script] tklib modules ctext]
package require ctext
if {[info commands ::ctext::tkcon_clearHighlightClasses] eq ""} {
    interp alias {} ::ctext::tkcon_clearHighlightClasses {} ::ctext::clearHighlightClasses
}
source [file join [file dirname $script] brlcad src tclscripts tkcon.tcl]

array set ::tkcon::OPT {
    overrideexit 0
    exec {}
}
array set ::tkcon::PRIV {
    appname {}
    apptype slave
    namesp ::
}
array set ::tkcon::COLOR {
    stderr #ff0000
    stdout #0000ff
    prompt #8f4433
    proc #008800
}
::tkcon::MainInit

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
