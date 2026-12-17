# openMSX script: log every I/O write (time in seconds, port, value) for
# comparison with the simulation (tools/cmp_iolog.py).
#
#   IOLOG=/path/io.log IOLOG_SECONDS=4 openmsx -machine Philips_NMS_8245 -script tools/openmsx_iolog.tcl
#
# The time is that of the start of the writing instruction (machine_info
# time in a watchpoint), not of the I/O cycle itself.
# Start openMSX with an empty CMOS (OPENMSX_HOME pointing to a fresh
# directory) when comparing with the simulation, whose RTC memory is empty.
set throttle off
set save_settings_on_exit off
set ::iolog [open $env(IOLOG) w]
debug set_watchpoint write_io {0x00 0xFF} {} {
	puts $::iolog "[format %.9f [machine_info time]] [format %02X [expr {$::wp_last_address & 0xFF}]] [format %02X $::wp_last_value]"
}
set secs 4
if {[info exists env(IOLOG_SECONDS)]} { set secs $env(IOLOG_SECONDS) }
after time $secs {close $::iolog; exit}
