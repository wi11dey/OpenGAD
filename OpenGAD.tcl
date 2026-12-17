#!/usr/bin/env tclsh

if {[info commands opendb] ne ""} {
    # .mgedrc
    set faceplate 0
} else {
    unset -nocomplain ::env(DISPLAY)
    exec ./build/brlcad/bin/mged --rcfile [file normalize [info script]] \
	-c -a tkswrast -r build/brlcad/share/db/traffic_light.g \
	<@stdin >@stdout 2>@stderr
}
