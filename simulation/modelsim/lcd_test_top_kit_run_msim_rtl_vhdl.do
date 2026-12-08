transcript on
if {[file exists rtl_work]} {
	vdel -lib rtl_work -all
}
vlib rtl_work
vmap work rtl_work

vcom -93 -work work {G:/Assignments/Final project Computer Arch/radar_pkg.vhd}
vcom -93 -work work {G:/Assignments/Final project Computer Arch/key_debounce.vhd}

