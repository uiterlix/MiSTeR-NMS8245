# openMSX script: after each write to I/O port 2Eh (the test cartridges'
# markers), take a raw double-size screenshot SHOTDIR/shot_<value>.png a
# fixed time later (SHOT_DELAY seconds, default 0.55); quit on marker FF.
# Also logs the markers with their times to SHOTDIR/markers.log.
#   SHOTDIR=/path openmsx -machine Philips_NMS_8245 -cart vdptest.rom -script tools/openmsx_shots.tcl
set save_settings_on_exit off
set ::shotdir $env(SHOTDIR)
set ::delay 0.55
if {[info exists env(SHOT_DELAY)]} { set ::delay $env(SHOT_DELAY) }
set ::mlog [open $::shotdir/markers.log w]
proc shot {v} {
	screenshot -raw -doublesize [format "%s/shot_%02X.png" $::shotdir $v]
}
debug set_watchpoint write_io 0x2E {} {
	set v $::wp_last_value
	puts $::mlog "[format %.9f [machine_info time]] [format %02X $v]"
	flush $::mlog
	if {$v == 255} {
		after time 0.2 {close $::mlog; exit}
	} else {
		after time $::delay "shot $v"
	}
}
