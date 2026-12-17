# openMSX script for the PSG test cartridge: on marker 01h (I/O port 2Eh)
# start recording the PSG channels to SHOTDIR/psg-*.wav, on marker FFh stop
# and quit.
#   SHOTDIR=/path openmsx -machine Philips_NMS_8245 -cart psgtest.rom -script tools/openmsx_psg.tcl
set save_settings_on_exit off
set ::shotdir $env(SHOTDIR)
debug set_watchpoint write_io 0x2E {} {
	set v $::wp_last_value
	if {$v == 1} {
		record_channels start -prefix $::shotdir/psg PSG
	} elseif {$v == 255} {
		record_channels stop PSG
		after time 0.1 exit
	}
}
