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

ttk::style theme use clam

pack [try {ttk::notebook .tabs} finally {
    .tabs add [ttk::frame .tabs.a] -text "thing1.asc"
    .tabs add [ttk::frame .tabs.b] -text "thing2.asc"
}] -side top -fill x
pack [try {ttk::panedwindow .split -orient horizontal} finally {
    .split add [try {ttk::frame .split.left} finally {
	grid \
	    [ctext .split.left.editor \
		 -width 45 \
		 -undo 1 \
		 -wrap none \
		 -highlightthickness 0 \
		 -font {Monoid 12} \
		 -yscrollcommand {.split.left.scrollbar set}] \
	    [ttk::scrollbar .split.left.scrollbar -orient vertical -command {.split.left.editor yview}] \
	    .split.left.scrollbar -sticky nsew
	grid columnconfigure .split.left 0 -weight 1
	grid rowconfigure .split.left 0 -weight 1
	grid propagate .split.left 0

	::tkcon::Highlight .split.left.editor tcl
	.split.left.editor tag configure command -font {Monoid 12 bold}
    }] -weight 1
    .split add [try {ttk::frame .split.right} finally {
	attach -t 0 -n .split.right.view tkswrast

	pack .split.right.view -fill both -expand 1
	pack propagate .split.right 0
    }] -weight 1
}] -fill both -expand 1

bind .split.left.editor <<Modified>> {
    if {[.split.left.editor edit modified]} {
        .split.left.editor edit modified 0
        puts "Modified"
    }
}

set faceplate 0
focus .split.left.editor.t
wm deiconify .

# e scene.c
# ae 35 25
# autoview
