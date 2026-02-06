# This script segment is generated automatically by AutoPilot

set axilite_register_dict [dict create]
set port_control {
in_img { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 16
	offset_end 27
}
out_img { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 28
	offset_end 39
}
lowres_ddr { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 40
	offset_end 51
}
x1_store_ddr { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 52
	offset_end 63
}
x2_store_ddr { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 64
	offset_end 75
}
x3_store_ddr { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 76
	offset_end 87
}
x4_store_ddr { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 88
	offset_end 99
}
x5_store_ddr { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 100
	offset_end 111
}
x6_store_ddr { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 112
	offset_end 123
}
curve_buf_low_ddr { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 124
	offset_end 135
}
curve_buf_high_ddr { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 136
	offset_end 147
}
img_buf_ddr { 
	dir I
	width 64
	depth 1
	mode ap_none
	offset 148
	offset_end 159
}
height { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 160
	offset_end 167
}
width { 
	dir I
	width 32
	depth 1
	mode ap_none
	offset 168
	offset_end 175
}
}
dict set axilite_register_dict control $port_control


