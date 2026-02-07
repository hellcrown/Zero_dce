set moduleName zero_dce_accel
set isTopModule 1
set isCombinational 0
set isDatapathOnly 0
set isPipelined 0
set pipeline_type none
set FunctionProtocol ap_ctrl_hs
set isOneStateSeq 0
set ProfileFlag 0
set StallSigGenFlag 0
set isEnableWaveformDebug 1
set hasInterrupt 0
set DLRegFirstOffset 0
set DLRegItemOffset 0
set svuvm_can_support 1
set cdfgNum 53
set C_modelName {zero_dce_accel}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ gmem0 int 32 regular {axi_master 2}  }
	{ gmem1 int 128 regular {axi_master 2}  }
	{ gmem2 int 128 regular {axi_master 2}  }
	{ in_img int 64 regular {axi_slave 0}  }
	{ out_img int 64 regular {axi_slave 0}  }
	{ lowres_ddr int 64 regular {axi_slave 0}  }
	{ x1_store_ddr int 64 regular {axi_slave 0}  }
	{ x2_store_ddr int 64 regular {axi_slave 0}  }
	{ x3_store_ddr int 64 regular {axi_slave 0}  }
	{ x4_store_ddr int 64 regular {axi_slave 0}  }
	{ x5_store_ddr int 64 regular {axi_slave 0}  }
	{ x6_store_ddr int 64 regular {axi_slave 0}  }
	{ curve_buf_low_ddr int 64 regular {axi_slave 0}  }
	{ curve_buf_high_ddr int 64 regular {axi_slave 0}  }
	{ img_buf_ddr int 64 regular {axi_slave 0}  }
	{ height int 32 regular {axi_slave 0}  }
	{ width int 32 regular {axi_slave 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "gmem0", "interface" : "axi_master", "bitwidth" : 32, "direction" : "READWRITE", "bitSlice":[ {"cElement": [{"cName": "in_img","offset": { "type": "dynamic","port_name": "in_img","bundle": "control"},"direction": "READONLY"},{"cName": "out_img","offset": { "type": "dynamic","port_name": "out_img","bundle": "control"},"direction": "WRITEONLY"}]}]} , 
 	{ "Name" : "gmem1", "interface" : "axi_master", "bitwidth" : 128, "direction" : "READWRITE", "bitSlice":[ {"cElement": [{"cName": "lowres_ddr","offset": { "type": "dynamic","port_name": "lowres_ddr","bundle": "control"},"direction": "READWRITE"},{"cName": "x1_store_ddr","offset": { "type": "dynamic","port_name": "x1_store_ddr","bundle": "control"},"direction": "READWRITE"},{"cName": "x2_store_ddr","offset": { "type": "dynamic","port_name": "x2_store_ddr","bundle": "control"},"direction": "READWRITE"},{"cName": "x3_store_ddr","offset": { "type": "dynamic","port_name": "x3_store_ddr","bundle": "control"},"direction": "READWRITE"},{"cName": "x4_store_ddr","offset": { "type": "dynamic","port_name": "x4_store_ddr","bundle": "control"},"direction": "READWRITE"},{"cName": "x5_store_ddr","offset": { "type": "dynamic","port_name": "x5_store_ddr","bundle": "control"},"direction": "READWRITE"},{"cName": "x6_store_ddr","offset": { "type": "dynamic","port_name": "x6_store_ddr","bundle": "control"},"direction": "READWRITE"},{"cName": "curve_buf_low_ddr","offset": { "type": "dynamic","port_name": "curve_buf_low_ddr","bundle": "control"},"direction": "READWRITE"}]}]} , 
 	{ "Name" : "gmem2", "interface" : "axi_master", "bitwidth" : 128, "direction" : "READWRITE", "bitSlice":[ {"cElement": [{"cName": "curve_buf_high_ddr","offset": { "type": "dynamic","port_name": "curve_buf_high_ddr","bundle": "control"},"direction": "READWRITE"},{"cName": "img_buf_ddr","offset": { "type": "dynamic","port_name": "img_buf_ddr","bundle": "control"},"direction": "READWRITE"}]}]} , 
 	{ "Name" : "in_img", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":16}, "offset_end" : {"in":27}} , 
 	{ "Name" : "out_img", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":28}, "offset_end" : {"in":39}} , 
 	{ "Name" : "lowres_ddr", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":40}, "offset_end" : {"in":51}} , 
 	{ "Name" : "x1_store_ddr", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":52}, "offset_end" : {"in":63}} , 
 	{ "Name" : "x2_store_ddr", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":64}, "offset_end" : {"in":75}} , 
 	{ "Name" : "x3_store_ddr", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":76}, "offset_end" : {"in":87}} , 
 	{ "Name" : "x4_store_ddr", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":88}, "offset_end" : {"in":99}} , 
 	{ "Name" : "x5_store_ddr", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":100}, "offset_end" : {"in":111}} , 
 	{ "Name" : "x6_store_ddr", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":112}, "offset_end" : {"in":123}} , 
 	{ "Name" : "curve_buf_low_ddr", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":124}, "offset_end" : {"in":135}} , 
 	{ "Name" : "curve_buf_high_ddr", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":136}, "offset_end" : {"in":147}} , 
 	{ "Name" : "img_buf_ddr", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 64, "direction" : "READONLY", "offset" : {"in":148}, "offset_end" : {"in":159}} , 
 	{ "Name" : "height", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":160}, "offset_end" : {"in":167}} , 
 	{ "Name" : "width", "interface" : "axi_slave", "bundle":"control","type":"ap_none","bitwidth" : 32, "direction" : "READONLY", "offset" : {"in":168}, "offset_end" : {"in":175}} ]}
# RTL Port declarations: 
set portNum 158
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst_n sc_in sc_logic 1 reset -1 active_low_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ m_axi_gmem0_AWVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_AWREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_AWADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem0_AWID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_AWLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_gmem0_AWSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_AWBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_AWLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_AWCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_AWPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_AWQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_AWREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_AWUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_WVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_WREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_WDATA sc_out sc_lv 32 signal 0 } 
	{ m_axi_gmem0_WSTRB sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_WLAST sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_WID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_WUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_ARVALID sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_ARREADY sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_ARADDR sc_out sc_lv 64 signal 0 } 
	{ m_axi_gmem0_ARID sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_ARLEN sc_out sc_lv 8 signal 0 } 
	{ m_axi_gmem0_ARSIZE sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_ARBURST sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_ARLOCK sc_out sc_lv 2 signal 0 } 
	{ m_axi_gmem0_ARCACHE sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_ARPROT sc_out sc_lv 3 signal 0 } 
	{ m_axi_gmem0_ARQOS sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_ARREGION sc_out sc_lv 4 signal 0 } 
	{ m_axi_gmem0_ARUSER sc_out sc_lv 1 signal 0 } 
	{ m_axi_gmem0_RVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_RREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_RDATA sc_in sc_lv 32 signal 0 } 
	{ m_axi_gmem0_RLAST sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_RID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_RUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_RRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem0_BVALID sc_in sc_logic 1 signal 0 } 
	{ m_axi_gmem0_BREADY sc_out sc_logic 1 signal 0 } 
	{ m_axi_gmem0_BRESP sc_in sc_lv 2 signal 0 } 
	{ m_axi_gmem0_BID sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem0_BUSER sc_in sc_lv 1 signal 0 } 
	{ m_axi_gmem1_AWVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem1_AWREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem1_AWADDR sc_out sc_lv 64 signal 1 } 
	{ m_axi_gmem1_AWID sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem1_AWLEN sc_out sc_lv 8 signal 1 } 
	{ m_axi_gmem1_AWSIZE sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem1_AWBURST sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem1_AWLOCK sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem1_AWCACHE sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem1_AWPROT sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem1_AWQOS sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem1_AWREGION sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem1_AWUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem1_WVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem1_WREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem1_WDATA sc_out sc_lv 128 signal 1 } 
	{ m_axi_gmem1_WSTRB sc_out sc_lv 16 signal 1 } 
	{ m_axi_gmem1_WLAST sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem1_WID sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem1_WUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem1_ARVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem1_ARREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem1_ARADDR sc_out sc_lv 64 signal 1 } 
	{ m_axi_gmem1_ARID sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem1_ARLEN sc_out sc_lv 8 signal 1 } 
	{ m_axi_gmem1_ARSIZE sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem1_ARBURST sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem1_ARLOCK sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem1_ARCACHE sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem1_ARPROT sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem1_ARQOS sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem1_ARREGION sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem1_ARUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem1_RVALID sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem1_RREADY sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem1_RDATA sc_in sc_lv 128 signal 1 } 
	{ m_axi_gmem1_RLAST sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem1_RID sc_in sc_lv 1 signal 1 } 
	{ m_axi_gmem1_RUSER sc_in sc_lv 1 signal 1 } 
	{ m_axi_gmem1_RRESP sc_in sc_lv 2 signal 1 } 
	{ m_axi_gmem1_BVALID sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem1_BREADY sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem1_BRESP sc_in sc_lv 2 signal 1 } 
	{ m_axi_gmem1_BID sc_in sc_lv 1 signal 1 } 
	{ m_axi_gmem1_BUSER sc_in sc_lv 1 signal 1 } 
	{ m_axi_gmem2_AWVALID sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem2_AWREADY sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem2_AWADDR sc_out sc_lv 64 signal 2 } 
	{ m_axi_gmem2_AWID sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem2_AWLEN sc_out sc_lv 8 signal 2 } 
	{ m_axi_gmem2_AWSIZE sc_out sc_lv 3 signal 2 } 
	{ m_axi_gmem2_AWBURST sc_out sc_lv 2 signal 2 } 
	{ m_axi_gmem2_AWLOCK sc_out sc_lv 2 signal 2 } 
	{ m_axi_gmem2_AWCACHE sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem2_AWPROT sc_out sc_lv 3 signal 2 } 
	{ m_axi_gmem2_AWQOS sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem2_AWREGION sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem2_AWUSER sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem2_WVALID sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem2_WREADY sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem2_WDATA sc_out sc_lv 128 signal 2 } 
	{ m_axi_gmem2_WSTRB sc_out sc_lv 16 signal 2 } 
	{ m_axi_gmem2_WLAST sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem2_WID sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem2_WUSER sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem2_ARVALID sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem2_ARREADY sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem2_ARADDR sc_out sc_lv 64 signal 2 } 
	{ m_axi_gmem2_ARID sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem2_ARLEN sc_out sc_lv 8 signal 2 } 
	{ m_axi_gmem2_ARSIZE sc_out sc_lv 3 signal 2 } 
	{ m_axi_gmem2_ARBURST sc_out sc_lv 2 signal 2 } 
	{ m_axi_gmem2_ARLOCK sc_out sc_lv 2 signal 2 } 
	{ m_axi_gmem2_ARCACHE sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem2_ARPROT sc_out sc_lv 3 signal 2 } 
	{ m_axi_gmem2_ARQOS sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem2_ARREGION sc_out sc_lv 4 signal 2 } 
	{ m_axi_gmem2_ARUSER sc_out sc_lv 1 signal 2 } 
	{ m_axi_gmem2_RVALID sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem2_RREADY sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem2_RDATA sc_in sc_lv 128 signal 2 } 
	{ m_axi_gmem2_RLAST sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem2_RID sc_in sc_lv 1 signal 2 } 
	{ m_axi_gmem2_RUSER sc_in sc_lv 1 signal 2 } 
	{ m_axi_gmem2_RRESP sc_in sc_lv 2 signal 2 } 
	{ m_axi_gmem2_BVALID sc_in sc_logic 1 signal 2 } 
	{ m_axi_gmem2_BREADY sc_out sc_logic 1 signal 2 } 
	{ m_axi_gmem2_BRESP sc_in sc_lv 2 signal 2 } 
	{ m_axi_gmem2_BID sc_in sc_lv 1 signal 2 } 
	{ m_axi_gmem2_BUSER sc_in sc_lv 1 signal 2 } 
	{ s_axi_control_AWVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_AWREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_AWADDR sc_in sc_lv 8 signal -1 } 
	{ s_axi_control_WVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_WREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_WDATA sc_in sc_lv 32 signal -1 } 
	{ s_axi_control_WSTRB sc_in sc_lv 4 signal -1 } 
	{ s_axi_control_ARVALID sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_ARREADY sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_ARADDR sc_in sc_lv 8 signal -1 } 
	{ s_axi_control_RVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_RREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_RDATA sc_out sc_lv 32 signal -1 } 
	{ s_axi_control_RRESP sc_out sc_lv 2 signal -1 } 
	{ s_axi_control_BVALID sc_out sc_logic 1 signal -1 } 
	{ s_axi_control_BREADY sc_in sc_logic 1 signal -1 } 
	{ s_axi_control_BRESP sc_out sc_lv 2 signal -1 } 
}
set NewPortList {[ 
	{ "name": "s_axi_control_AWADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "control", "role": "AWADDR" },"address":[{"name":"in_img","role":"data","value":"16"},{"name":"out_img","role":"data","value":"28"},{"name":"lowres_ddr","role":"data","value":"40"},{"name":"x1_store_ddr","role":"data","value":"52"},{"name":"x2_store_ddr","role":"data","value":"64"},{"name":"x3_store_ddr","role":"data","value":"76"},{"name":"x4_store_ddr","role":"data","value":"88"},{"name":"x5_store_ddr","role":"data","value":"100"},{"name":"x6_store_ddr","role":"data","value":"112"},{"name":"curve_buf_low_ddr","role":"data","value":"124"},{"name":"curve_buf_high_ddr","role":"data","value":"136"},{"name":"img_buf_ddr","role":"data","value":"148"},{"name":"height","role":"data","value":"160"},{"name":"width","role":"data","value":"168"}] },
	{ "name": "s_axi_control_AWVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWVALID" } },
	{ "name": "s_axi_control_AWREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "AWREADY" } },
	{ "name": "s_axi_control_WVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WVALID" } },
	{ "name": "s_axi_control_WREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "WREADY" } },
	{ "name": "s_axi_control_WDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "WDATA" } },
	{ "name": "s_axi_control_WSTRB", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "control", "role": "WSTRB" } },
	{ "name": "s_axi_control_ARADDR", "direction": "in", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "control", "role": "ARADDR" },"address":[] },
	{ "name": "s_axi_control_ARVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARVALID" } },
	{ "name": "s_axi_control_ARREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "ARREADY" } },
	{ "name": "s_axi_control_RVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RVALID" } },
	{ "name": "s_axi_control_RREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "RREADY" } },
	{ "name": "s_axi_control_RDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "control", "role": "RDATA" } },
	{ "name": "s_axi_control_RRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "RRESP" } },
	{ "name": "s_axi_control_BVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BVALID" } },
	{ "name": "s_axi_control_BREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "control", "role": "BREADY" } },
	{ "name": "s_axi_control_BRESP", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "control", "role": "BRESP" } }, 
 	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst_n", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "m_axi_gmem0_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWVALID" }} , 
 	{ "name": "m_axi_gmem0_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWREADY" }} , 
 	{ "name": "m_axi_gmem0_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem0", "role": "AWADDR" }} , 
 	{ "name": "m_axi_gmem0_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWID" }} , 
 	{ "name": "m_axi_gmem0_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem0", "role": "AWLEN" }} , 
 	{ "name": "m_axi_gmem0_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_gmem0_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "AWBURST" }} , 
 	{ "name": "m_axi_gmem0_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_gmem0_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_gmem0_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "AWPROT" }} , 
 	{ "name": "m_axi_gmem0_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "AWQOS" }} , 
 	{ "name": "m_axi_gmem0_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "AWREGION" }} , 
 	{ "name": "m_axi_gmem0_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "AWUSER" }} , 
 	{ "name": "m_axi_gmem0_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WVALID" }} , 
 	{ "name": "m_axi_gmem0_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WREADY" }} , 
 	{ "name": "m_axi_gmem0_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem0", "role": "WDATA" }} , 
 	{ "name": "m_axi_gmem0_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "WSTRB" }} , 
 	{ "name": "m_axi_gmem0_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WLAST" }} , 
 	{ "name": "m_axi_gmem0_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WID" }} , 
 	{ "name": "m_axi_gmem0_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "WUSER" }} , 
 	{ "name": "m_axi_gmem0_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARVALID" }} , 
 	{ "name": "m_axi_gmem0_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARREADY" }} , 
 	{ "name": "m_axi_gmem0_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem0", "role": "ARADDR" }} , 
 	{ "name": "m_axi_gmem0_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARID" }} , 
 	{ "name": "m_axi_gmem0_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem0", "role": "ARLEN" }} , 
 	{ "name": "m_axi_gmem0_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_gmem0_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "ARBURST" }} , 
 	{ "name": "m_axi_gmem0_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_gmem0_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_gmem0_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem0", "role": "ARPROT" }} , 
 	{ "name": "m_axi_gmem0_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "ARQOS" }} , 
 	{ "name": "m_axi_gmem0_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem0", "role": "ARREGION" }} , 
 	{ "name": "m_axi_gmem0_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "ARUSER" }} , 
 	{ "name": "m_axi_gmem0_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RVALID" }} , 
 	{ "name": "m_axi_gmem0_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RREADY" }} , 
 	{ "name": "m_axi_gmem0_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem0", "role": "RDATA" }} , 
 	{ "name": "m_axi_gmem0_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RLAST" }} , 
 	{ "name": "m_axi_gmem0_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RID" }} , 
 	{ "name": "m_axi_gmem0_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "RUSER" }} , 
 	{ "name": "m_axi_gmem0_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "RRESP" }} , 
 	{ "name": "m_axi_gmem0_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BVALID" }} , 
 	{ "name": "m_axi_gmem0_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BREADY" }} , 
 	{ "name": "m_axi_gmem0_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem0", "role": "BRESP" }} , 
 	{ "name": "m_axi_gmem0_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BID" }} , 
 	{ "name": "m_axi_gmem0_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem0", "role": "BUSER" }} , 
 	{ "name": "m_axi_gmem1_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "AWVALID" }} , 
 	{ "name": "m_axi_gmem1_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "AWREADY" }} , 
 	{ "name": "m_axi_gmem1_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem1", "role": "AWADDR" }} , 
 	{ "name": "m_axi_gmem1_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "AWID" }} , 
 	{ "name": "m_axi_gmem1_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem1", "role": "AWLEN" }} , 
 	{ "name": "m_axi_gmem1_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem1", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_gmem1_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "AWBURST" }} , 
 	{ "name": "m_axi_gmem1_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_gmem1_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_gmem1_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem1", "role": "AWPROT" }} , 
 	{ "name": "m_axi_gmem1_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "AWQOS" }} , 
 	{ "name": "m_axi_gmem1_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "AWREGION" }} , 
 	{ "name": "m_axi_gmem1_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "AWUSER" }} , 
 	{ "name": "m_axi_gmem1_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "WVALID" }} , 
 	{ "name": "m_axi_gmem1_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "WREADY" }} , 
 	{ "name": "m_axi_gmem1_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":128, "type": "signal", "bundle":{"name": "gmem1", "role": "WDATA" }} , 
 	{ "name": "m_axi_gmem1_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gmem1", "role": "WSTRB" }} , 
 	{ "name": "m_axi_gmem1_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "WLAST" }} , 
 	{ "name": "m_axi_gmem1_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "WID" }} , 
 	{ "name": "m_axi_gmem1_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "WUSER" }} , 
 	{ "name": "m_axi_gmem1_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "ARVALID" }} , 
 	{ "name": "m_axi_gmem1_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "ARREADY" }} , 
 	{ "name": "m_axi_gmem1_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem1", "role": "ARADDR" }} , 
 	{ "name": "m_axi_gmem1_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "ARID" }} , 
 	{ "name": "m_axi_gmem1_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem1", "role": "ARLEN" }} , 
 	{ "name": "m_axi_gmem1_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem1", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_gmem1_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "ARBURST" }} , 
 	{ "name": "m_axi_gmem1_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_gmem1_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_gmem1_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem1", "role": "ARPROT" }} , 
 	{ "name": "m_axi_gmem1_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "ARQOS" }} , 
 	{ "name": "m_axi_gmem1_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem1", "role": "ARREGION" }} , 
 	{ "name": "m_axi_gmem1_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "ARUSER" }} , 
 	{ "name": "m_axi_gmem1_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "RVALID" }} , 
 	{ "name": "m_axi_gmem1_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "RREADY" }} , 
 	{ "name": "m_axi_gmem1_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":128, "type": "signal", "bundle":{"name": "gmem1", "role": "RDATA" }} , 
 	{ "name": "m_axi_gmem1_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "RLAST" }} , 
 	{ "name": "m_axi_gmem1_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "RID" }} , 
 	{ "name": "m_axi_gmem1_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "RUSER" }} , 
 	{ "name": "m_axi_gmem1_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "RRESP" }} , 
 	{ "name": "m_axi_gmem1_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "BVALID" }} , 
 	{ "name": "m_axi_gmem1_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "BREADY" }} , 
 	{ "name": "m_axi_gmem1_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem1", "role": "BRESP" }} , 
 	{ "name": "m_axi_gmem1_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "BID" }} , 
 	{ "name": "m_axi_gmem1_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem1", "role": "BUSER" }} , 
 	{ "name": "m_axi_gmem2_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "AWVALID" }} , 
 	{ "name": "m_axi_gmem2_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "AWREADY" }} , 
 	{ "name": "m_axi_gmem2_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem2", "role": "AWADDR" }} , 
 	{ "name": "m_axi_gmem2_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "AWID" }} , 
 	{ "name": "m_axi_gmem2_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem2", "role": "AWLEN" }} , 
 	{ "name": "m_axi_gmem2_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem2", "role": "AWSIZE" }} , 
 	{ "name": "m_axi_gmem2_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "AWBURST" }} , 
 	{ "name": "m_axi_gmem2_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "AWLOCK" }} , 
 	{ "name": "m_axi_gmem2_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "AWCACHE" }} , 
 	{ "name": "m_axi_gmem2_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem2", "role": "AWPROT" }} , 
 	{ "name": "m_axi_gmem2_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "AWQOS" }} , 
 	{ "name": "m_axi_gmem2_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "AWREGION" }} , 
 	{ "name": "m_axi_gmem2_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "AWUSER" }} , 
 	{ "name": "m_axi_gmem2_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "WVALID" }} , 
 	{ "name": "m_axi_gmem2_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "WREADY" }} , 
 	{ "name": "m_axi_gmem2_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":128, "type": "signal", "bundle":{"name": "gmem2", "role": "WDATA" }} , 
 	{ "name": "m_axi_gmem2_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gmem2", "role": "WSTRB" }} , 
 	{ "name": "m_axi_gmem2_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "WLAST" }} , 
 	{ "name": "m_axi_gmem2_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "WID" }} , 
 	{ "name": "m_axi_gmem2_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "WUSER" }} , 
 	{ "name": "m_axi_gmem2_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "ARVALID" }} , 
 	{ "name": "m_axi_gmem2_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "ARREADY" }} , 
 	{ "name": "m_axi_gmem2_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem2", "role": "ARADDR" }} , 
 	{ "name": "m_axi_gmem2_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "ARID" }} , 
 	{ "name": "m_axi_gmem2_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":8, "type": "signal", "bundle":{"name": "gmem2", "role": "ARLEN" }} , 
 	{ "name": "m_axi_gmem2_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem2", "role": "ARSIZE" }} , 
 	{ "name": "m_axi_gmem2_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "ARBURST" }} , 
 	{ "name": "m_axi_gmem2_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "ARLOCK" }} , 
 	{ "name": "m_axi_gmem2_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "ARCACHE" }} , 
 	{ "name": "m_axi_gmem2_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem2", "role": "ARPROT" }} , 
 	{ "name": "m_axi_gmem2_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "ARQOS" }} , 
 	{ "name": "m_axi_gmem2_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "ARREGION" }} , 
 	{ "name": "m_axi_gmem2_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "ARUSER" }} , 
 	{ "name": "m_axi_gmem2_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "RVALID" }} , 
 	{ "name": "m_axi_gmem2_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "RREADY" }} , 
 	{ "name": "m_axi_gmem2_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":128, "type": "signal", "bundle":{"name": "gmem2", "role": "RDATA" }} , 
 	{ "name": "m_axi_gmem2_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "RLAST" }} , 
 	{ "name": "m_axi_gmem2_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "RID" }} , 
 	{ "name": "m_axi_gmem2_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "RUSER" }} , 
 	{ "name": "m_axi_gmem2_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "RRESP" }} , 
 	{ "name": "m_axi_gmem2_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "BVALID" }} , 
 	{ "name": "m_axi_gmem2_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "BREADY" }} , 
 	{ "name": "m_axi_gmem2_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "BRESP" }} , 
 	{ "name": "m_axi_gmem2_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "BID" }} , 
 	{ "name": "m_axi_gmem2_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "BUSER" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12", "13", "14", "15", "16", "17", "18", "19", "20", "21", "22", "29", "67", "98", "133", "183", "221", "222", "223", "224", "225"],
		"CDFG" : "zero_dce_accel",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem0", "Type" : "MAXI", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "22", "SubInstance" : "grp_downsample_to_ddr_fu_290", "Port" : "gmem0", "Inst_start_state" : "2", "Inst_end_state" : "3"},
					{"ID" : "183", "SubInstance" : "grp_upsample_and_enhance_fu_402", "Port" : "gmem0", "Inst_start_state" : "18", "Inst_end_state" : "19"}]},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "22", "SubInstance" : "grp_downsample_to_ddr_fu_290", "Port" : "gmem1", "Inst_start_state" : "2", "Inst_end_state" : "3"},
					{"ID" : "29", "SubInstance" : "grp_run_layer_ddr_to_ddr_3_16_s_fu_304", "Port" : "gmem1", "Inst_start_state" : "4", "Inst_end_state" : "5"},
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "gmem1", "Inst_start_state" : "10", "Inst_end_state" : "11"},
					{"ID" : "98", "SubInstance" : "grp_run_concat_layer_ddr_16_16_s_fu_352", "Port" : "gmem1", "Inst_start_state" : "14", "Inst_end_state" : "15"},
					{"ID" : "133", "SubInstance" : "grp_run_curve_layer_ddr_16_3_s_fu_377", "Port" : "gmem1", "Inst_start_state" : "16", "Inst_end_state" : "17"},
					{"ID" : "183", "SubInstance" : "grp_upsample_and_enhance_fu_402", "Port" : "gmem1", "Inst_start_state" : "18", "Inst_end_state" : "19"}]},
			{"Name" : "gmem2", "Type" : "MAXI", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "183", "SubInstance" : "grp_upsample_and_enhance_fu_402", "Port" : "gmem2", "Inst_start_state" : "18", "Inst_end_state" : "19"}]},
			{"Name" : "in_img", "Type" : "None", "Direction" : "I"},
			{"Name" : "out_img", "Type" : "None", "Direction" : "I"},
			{"Name" : "lowres_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "x1_store_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "x2_store_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "x3_store_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "x4_store_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "x5_store_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "x6_store_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "curve_buf_low_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "curve_buf_high_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "img_buf_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "e_conv1_depth_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "29", "SubInstance" : "grp_run_layer_ddr_to_ddr_3_16_s_fu_304", "Port" : "e_conv1_depth_b", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "e_conv1_depth_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "29", "SubInstance" : "grp_run_layer_ddr_to_ddr_3_16_s_fu_304", "Port" : "e_conv1_depth_w", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "29", "SubInstance" : "grp_run_layer_ddr_to_ddr_3_16_s_fu_304", "Port" : "line_buf", "Inst_start_state" : "4", "Inst_end_state" : "5"},
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "line_buf", "Inst_start_state" : "10", "Inst_end_state" : "11"},
					{"ID" : "98", "SubInstance" : "grp_run_concat_layer_ddr_16_16_s_fu_352", "Port" : "line_buf", "Inst_start_state" : "14", "Inst_end_state" : "15"},
					{"ID" : "133", "SubInstance" : "grp_run_curve_layer_ddr_16_3_s_fu_377", "Port" : "line_buf", "Inst_start_state" : "16", "Inst_end_state" : "17"}]},
			{"Name" : "e_conv1_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "29", "SubInstance" : "grp_run_layer_ddr_to_ddr_3_16_s_fu_304", "Port" : "e_conv1_point_b", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "e_conv1_point_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "29", "SubInstance" : "grp_run_layer_ddr_to_ddr_3_16_s_fu_304", "Port" : "e_conv1_point_w", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "e_conv2_depth_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "dw_w", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv2_depth_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "dw_b", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv2_point_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "pw_w", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv2_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "pw_b", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv3_depth_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "dw_w", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv3_depth_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "dw_b", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv3_point_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "pw_w", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv3_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "pw_b", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv4_depth_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "dw_w", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv4_depth_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "dw_b", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv4_point_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "pw_w", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv4_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "67", "SubInstance" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Port" : "pw_b", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "e_conv5_depth_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "98", "SubInstance" : "grp_run_concat_layer_ddr_16_16_s_fu_352", "Port" : "dw_w", "Inst_start_state" : "14", "Inst_end_state" : "15"}]},
			{"Name" : "e_conv5_depth_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "98", "SubInstance" : "grp_run_concat_layer_ddr_16_16_s_fu_352", "Port" : "dw_b", "Inst_start_state" : "14", "Inst_end_state" : "15"}]},
			{"Name" : "e_conv5_point_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "98", "SubInstance" : "grp_run_concat_layer_ddr_16_16_s_fu_352", "Port" : "pw_w", "Inst_start_state" : "14", "Inst_end_state" : "15"}]},
			{"Name" : "e_conv5_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "98", "SubInstance" : "grp_run_concat_layer_ddr_16_16_s_fu_352", "Port" : "pw_b", "Inst_start_state" : "14", "Inst_end_state" : "15"}]},
			{"Name" : "e_conv6_depth_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "98", "SubInstance" : "grp_run_concat_layer_ddr_16_16_s_fu_352", "Port" : "dw_w", "Inst_start_state" : "14", "Inst_end_state" : "15"}]},
			{"Name" : "e_conv6_depth_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "98", "SubInstance" : "grp_run_concat_layer_ddr_16_16_s_fu_352", "Port" : "dw_b", "Inst_start_state" : "14", "Inst_end_state" : "15"}]},
			{"Name" : "e_conv6_point_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "98", "SubInstance" : "grp_run_concat_layer_ddr_16_16_s_fu_352", "Port" : "pw_w", "Inst_start_state" : "14", "Inst_end_state" : "15"}]},
			{"Name" : "e_conv6_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "98", "SubInstance" : "grp_run_concat_layer_ddr_16_16_s_fu_352", "Port" : "pw_b", "Inst_start_state" : "14", "Inst_end_state" : "15"}]},
			{"Name" : "e_conv7_depth_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "133", "SubInstance" : "grp_run_curve_layer_ddr_16_3_s_fu_377", "Port" : "e_conv7_depth_b", "Inst_start_state" : "16", "Inst_end_state" : "17"}]},
			{"Name" : "e_conv7_depth_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "133", "SubInstance" : "grp_run_curve_layer_ddr_16_3_s_fu_377", "Port" : "e_conv7_depth_w", "Inst_start_state" : "16", "Inst_end_state" : "17"}]},
			{"Name" : "e_conv7_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "133", "SubInstance" : "grp_run_curve_layer_ddr_16_3_s_fu_377", "Port" : "e_conv7_point_b", "Inst_start_state" : "16", "Inst_end_state" : "17"}]},
			{"Name" : "e_conv7_point_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "133", "SubInstance" : "grp_run_curve_layer_ddr_16_3_s_fu_377", "Port" : "e_conv7_point_w", "Inst_start_state" : "16", "Inst_end_state" : "17"}]},
			{"Name" : "tanh_table", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "133", "SubInstance" : "grp_run_curve_layer_ddr_16_3_s_fu_377", "Port" : "tanh_table", "Inst_start_state" : "16", "Inst_end_state" : "17"}]},
			{"Name" : "rgb_gain", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "133", "SubInstance" : "grp_run_curve_layer_ddr_16_3_s_fu_377", "Port" : "rgb_gain", "Inst_start_state" : "16", "Inst_end_state" : "17"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.line_buf_U", "Parent" : "0"},
	{"ID" : "2", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv2_depth_w_U", "Parent" : "0"},
	{"ID" : "3", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv2_depth_b_U", "Parent" : "0"},
	{"ID" : "4", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv2_point_w_U", "Parent" : "0"},
	{"ID" : "5", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv2_point_b_U", "Parent" : "0"},
	{"ID" : "6", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv3_depth_w_U", "Parent" : "0"},
	{"ID" : "7", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv3_depth_b_U", "Parent" : "0"},
	{"ID" : "8", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv3_point_w_U", "Parent" : "0"},
	{"ID" : "9", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv3_point_b_U", "Parent" : "0"},
	{"ID" : "10", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv4_depth_w_U", "Parent" : "0"},
	{"ID" : "11", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv4_depth_b_U", "Parent" : "0"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv4_point_w_U", "Parent" : "0"},
	{"ID" : "13", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv4_point_b_U", "Parent" : "0"},
	{"ID" : "14", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv5_depth_w_U", "Parent" : "0"},
	{"ID" : "15", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv5_depth_b_U", "Parent" : "0"},
	{"ID" : "16", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv5_point_w_U", "Parent" : "0"},
	{"ID" : "17", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv5_point_b_U", "Parent" : "0"},
	{"ID" : "18", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv6_depth_w_U", "Parent" : "0"},
	{"ID" : "19", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv6_depth_b_U", "Parent" : "0"},
	{"ID" : "20", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv6_point_w_U", "Parent" : "0"},
	{"ID" : "21", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.e_conv6_point_b_U", "Parent" : "0"},
	{"ID" : "22", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_downsample_to_ddr_fu_290", "Parent" : "0", "Child" : ["23"],
		"CDFG" : "downsample_to_ddr",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem0", "Type" : "MAXI", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_downsample_12x_fu_86", "Port" : "gmem0", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "in_img", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "23", "SubInstance" : "grp_downsample_12x_fu_86", "Port" : "gmem1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "lowres_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "out_height_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "out_width_read", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "23", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_downsample_to_ddr_fu_290.grp_downsample_12x_fu_86", "Parent" : "22", "Child" : ["24", "27", "28"],
		"CDFG" : "downsample_12x",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem0", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem0_blk_n_AR", "Type" : "RtlSignal"},
					{"Name" : "gmem0_blk_n_R", "Type" : "RtlSignal"}]},
			{"Name" : "in_img", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem1_blk_n_W", "Type" : "RtlSignal"},
					{"Name" : "gmem1_blk_n_B", "Type" : "RtlSignal"}]},
			{"Name" : "lowres_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "out_height_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "out_width_read", "Type" : "None", "Direction" : "I"},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_176_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "22", "FirstState" : "ap_ST_fsm_state4", "LastState" : ["ap_ST_fsm_state17"], "QuitState" : ["ap_ST_fsm_state4"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state18"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_172_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "22", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state22"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "24", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_downsample_to_ddr_fu_290.grp_downsample_12x_fu_86.grp_downsample_12x_Pipeline_VITIS_LOOP_190_3_fu_284", "Parent" : "23", "Child" : ["25", "26"],
		"CDFG" : "downsample_12x_Pipeline_VITIS_LOOP_190_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "10", "EstimateLatencyMax" : "10",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "r_3", "Type" : "None", "Direction" : "I"},
			{"Name" : "g_3", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln186_2", "Type" : "None", "Direction" : "I"},
			{"Name" : "w0_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_190_3", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "25", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_downsample_to_ddr_fu_290.grp_downsample_12x_fu_86.grp_downsample_12x_Pipeline_VITIS_LOOP_190_3_fu_284.partset_128ns_128ns_16ns_32ns_128_1_1_U1", "Parent" : "24"},
	{"ID" : "26", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_downsample_to_ddr_fu_290.grp_downsample_12x_fu_86.grp_downsample_12x_Pipeline_VITIS_LOOP_190_3_fu_284.flow_control_loop_pipe_sequential_init_U", "Parent" : "24"},
	{"ID" : "27", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_downsample_to_ddr_fu_290.grp_downsample_12x_fu_86.mul_10ns_12ns_21_1_1_U7", "Parent" : "23"},
	{"ID" : "28", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_downsample_to_ddr_fu_290.grp_downsample_12x_fu_86.mul_11ns_10ns_20_1_1_U8", "Parent" : "23"},
	{"ID" : "29", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304", "Parent" : "0", "Child" : ["30", "33", "61", "64", "65", "66"],
		"CDFG" : "run_layer_ddr_to_ddr_3_16_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "30", "SubInstance" : "grp_read_mem_to_stream_fu_94", "Port" : "gmem1", "Inst_start_state" : "2", "Inst_end_state" : "3"},
					{"ID" : "61", "SubInstance" : "grp_write_stream_to_mem_fu_122", "Port" : "gmem1", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "in_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "out_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "e_conv1_depth_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "33", "SubInstance" : "grp_fused_conv_block_5_fu_104", "Port" : "e_conv1_depth_b", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "e_conv1_depth_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "33", "SubInstance" : "grp_fused_conv_block_5_fu_104", "Port" : "e_conv1_depth_w", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "33", "SubInstance" : "grp_fused_conv_block_5_fu_104", "Port" : "line_buf", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "e_conv1_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "33", "SubInstance" : "grp_fused_conv_block_5_fu_104", "Port" : "e_conv1_point_b", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "e_conv1_point_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "33", "SubInstance" : "grp_fused_conv_block_5_fu_104", "Port" : "e_conv1_point_w", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}]},
	{"ID" : "30", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_read_mem_to_stream_fu_94", "Parent" : "29", "Child" : ["31"],
		"CDFG" : "read_mem_to_stream",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_AR", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "31", "SubInstance" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Port" : "gmem1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "in_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "s_main", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "31", "SubInstance" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Port" : "s_main", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "npix", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "31", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_read_mem_to_stream_fu_94.grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Parent" : "30", "Child" : ["32"],
		"CDFG" : "read_mem_to_stream_Pipeline_VITIS_LOOP_835_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "npix", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_R", "Type" : "RtlSignal"}]},
			{"Name" : "sext_ln835", "Type" : "None", "Direction" : "I"},
			{"Name" : "s_main", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "s_main_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_835_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "32", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_read_mem_to_stream_fu_94.grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62.flow_control_loop_pipe_sequential_init_U", "Parent" : "31"},
	{"ID" : "33", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104", "Parent" : "29", "Child" : ["34", "39", "51", "53", "55", "56", "57", "58", "59", "60"],
		"CDFG" : "fused_conv_block_5",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "34", "Name" : "depthwise_3x3_stream_6_U0"},
			{"ID" : "51", "Name" : "fused_conv_block_Block_entry_proc_6_U0"}],
		"OutputProcess" : [
			{"ID" : "34", "Name" : "depthwise_3x3_stream_6_U0"},
			{"ID" : "53", "Name" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_3_U0"}],
		"Port" : [
			{"Name" : "s_in", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "34", "SubInstance" : "depthwise_3x3_stream_6_U0", "Port" : "s_in"}]},
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "53", "SubInstance" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_3_U0", "Port" : "s_out"}]},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "e_conv1_depth_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "34", "SubInstance" : "depthwise_3x3_stream_6_U0", "Port" : "e_conv1_depth_b"}]},
			{"Name" : "e_conv1_depth_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "34", "SubInstance" : "depthwise_3x3_stream_6_U0", "Port" : "e_conv1_depth_w"}]},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "34", "SubInstance" : "depthwise_3x3_stream_6_U0", "Port" : "line_buf"}]},
			{"Name" : "e_conv1_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "39", "SubInstance" : "pointwise_1x1_stream_7_U0", "Port" : "e_conv1_point_b"}]},
			{"Name" : "e_conv1_point_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "39", "SubInstance" : "pointwise_1x1_stream_7_U0", "Port" : "e_conv1_point_w"}]}]},
	{"ID" : "34", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.depthwise_3x3_stream_6_U0", "Parent" : "33", "Child" : ["35", "36", "37", "38"],
		"CDFG" : "depthwise_3x3_stream_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "s_in", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_in_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "temp_stream", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["39"], "DependentChan" : "55", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "height_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["39"], "DependentChan" : "56", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "width_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["39"], "DependentChan" : "57", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "e_conv1_depth_b", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "e_conv1_depth_w", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_447_6", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state22", "LastState" : ["ap_ST_fsm_state25"], "QuitState" : ["ap_ST_fsm_state22"], "PreState" : ["ap_ST_fsm_state21"], "PostState" : ["ap_ST_fsm_state21"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_446_5", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state21", "LastState" : ["ap_ST_fsm_state22"], "QuitState" : ["ap_ST_fsm_state21"], "PreState" : ["ap_ST_fsm_state19", "ap_ST_fsm_state20"], "PostState" : ["ap_ST_fsm_state19"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_436_4", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state19", "LastState" : ["ap_ST_fsm_state21"], "QuitState" : ["ap_ST_fsm_state19"], "PreState" : ["ap_ST_fsm_state18"], "PostState" : ["ap_ST_fsm_state26"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_415_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state33"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state2"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_414_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "35", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.depthwise_3x3_stream_6_U0.e_conv1_depth_b_U", "Parent" : "34"},
	{"ID" : "36", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.depthwise_3x3_stream_6_U0.e_conv1_depth_w_U", "Parent" : "34"},
	{"ID" : "37", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.depthwise_3x3_stream_6_U0.outp_U", "Parent" : "34"},
	{"ID" : "38", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.depthwise_3x3_stream_6_U0.mul_16s_8s_24_1_1_U35", "Parent" : "34"},
	{"ID" : "39", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0", "Parent" : "33", "Child" : ["40", "41", "42", "43", "44", "47", "49", "50"],
		"CDFG" : "pointwise_1x1_stream_7",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "34",
		"StartFifo" : "start_for_pointwise_1x1_stream_7_U0_U",
		"Port" : [
			{"Name" : "temp_stream", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["34"], "DependentChan" : "55", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "temp_stream2", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["53"], "DependentChan" : "58", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "height", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["34"], "DependentChan" : "56", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "width", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["34"], "DependentChan" : "57", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "e_conv1_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "44", "SubInstance" : "grp_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_515_2_fu_594", "Port" : "e_conv1_point_b", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "e_conv1_point_w", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_521_3_VITIS_LOOP_526_4", "PipelineType" : "pipeline",
				"LoopDec" : {"FSMBitwidth" : "23", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "PreState" : ["ap_ST_fsm_state9"], "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "PostState" : ["ap_ST_fsm_state14"]}},
			{"Name" : "VITIS_LOOP_500_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "23", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state24"], "QuitState" : ["ap_ST_fsm_pp0_stage2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_pp0_stage0"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "40", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0.e_conv1_point_w_U", "Parent" : "39"},
	{"ID" : "41", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0.p_U", "Parent" : "39"},
	{"ID" : "42", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0.local_out_U", "Parent" : "39"},
	{"ID" : "43", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0.o_U", "Parent" : "39"},
	{"ID" : "44", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0.grp_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_515_2_fu_594", "Parent" : "39", "Child" : ["45", "46"],
		"CDFG" : "pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_515_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "local_out", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "e_conv1_point_b", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_515_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "45", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0.grp_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_515_2_fu_594.e_conv1_point_b_U", "Parent" : "44"},
	{"ID" : "46", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0.grp_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_515_2_fu_594.flow_control_loop_pipe_sequential_init_U", "Parent" : "44"},
	{"ID" : "47", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0.grp_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_540_5_fu_601", "Parent" : "39", "Child" : ["48"],
		"CDFG" : "pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_540_5",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "local_out", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "o", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_540_5", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "48", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0.grp_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_540_5_fu_601.flow_control_loop_pipe_sequential_init_U", "Parent" : "47"},
	{"ID" : "49", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0.mul_31ns_31ns_32_1_1_U51", "Parent" : "39"},
	{"ID" : "50", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.pointwise_1x1_stream_7_U0.mul_16s_9s_25_1_1_U52", "Parent" : "39"},
	{"ID" : "51", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.fused_conv_block_Block_entry_proc_6_U0", "Parent" : "33", "Child" : ["52"],
		"CDFG" : "fused_conv_block_Block_entry_proc_6",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "52", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.fused_conv_block_Block_entry_proc_6_U0.mul_31ns_31ns_32_1_1_U63", "Parent" : "51"},
	{"ID" : "53", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.fused_conv_block_Loop_VITIS_LOOP_685_1_proc_3_U0", "Parent" : "33", "Child" : ["54"],
		"CDFG" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["51"], "DependentChan" : "59", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "temp_stream2", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["39"], "DependentChan" : "58", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "s_out_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_685_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "54", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.fused_conv_block_Loop_VITIS_LOOP_685_1_proc_3_U0.flow_control_loop_pipe_U", "Parent" : "53"},
	{"ID" : "55", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.temp_stream_U", "Parent" : "33"},
	{"ID" : "56", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.height_c_U", "Parent" : "33"},
	{"ID" : "57", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.width_c_U", "Parent" : "33"},
	{"ID" : "58", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.temp_stream2_U", "Parent" : "33"},
	{"ID" : "59", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.mul_loc_channel_U", "Parent" : "33"},
	{"ID" : "60", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_fused_conv_block_5_fu_104.start_for_pointwise_1x1_stream_7_U0_U", "Parent" : "33"},
	{"ID" : "61", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_write_stream_to_mem_fu_122", "Parent" : "29", "Child" : ["62"],
		"CDFG" : "write_stream_to_mem",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65", "Port" : "s_out", "Inst_start_state" : "3", "Inst_end_state" : "4"}]},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem1_blk_n_B", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "62", "SubInstance" : "grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65", "Port" : "gmem1", "Inst_start_state" : "3", "Inst_end_state" : "4"}]},
			{"Name" : "out_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "npix", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "62", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_write_stream_to_mem_fu_122.grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65", "Parent" : "61", "Child" : ["63"],
		"CDFG" : "write_stream_to_mem_Pipeline_VITIS_LOOP_856_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "npix", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_W", "Type" : "RtlSignal"}]},
			{"Name" : "sext_ln856", "Type" : "None", "Direction" : "I"},
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_out_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_856_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "63", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.grp_write_stream_to_mem_fu_122.grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65.flow_control_loop_pipe_sequential_init_U", "Parent" : "62"},
	{"ID" : "64", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.mul_31ns_31ns_32_1_1_U88", "Parent" : "29"},
	{"ID" : "65", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.s_in_fifo_U", "Parent" : "29"},
	{"ID" : "66", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_3_16_s_fu_304.s_out_fifo_U", "Parent" : "29"},
	{"ID" : "67", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324", "Parent" : "0", "Child" : ["68", "71", "92", "95", "96", "97"],
		"CDFG" : "run_layer_ddr_to_ddr_16_16_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "68", "SubInstance" : "grp_read_mem_to_stream_fu_94", "Port" : "gmem1", "Inst_start_state" : "2", "Inst_end_state" : "3"},
					{"ID" : "92", "SubInstance" : "grp_write_stream_to_mem_fu_122", "Port" : "gmem1", "Inst_start_state" : "6", "Inst_end_state" : "7"}]},
			{"Name" : "in_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "out_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "dw_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "grp_fused_conv_block_3_fu_104", "Port" : "dw_weights", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "dw_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "grp_fused_conv_block_3_fu_104", "Port" : "dw_bias", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pw_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "grp_fused_conv_block_3_fu_104", "Port" : "pw_weights", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "pw_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "grp_fused_conv_block_3_fu_104", "Port" : "pw_bias", "Inst_start_state" : "4", "Inst_end_state" : "5"}]},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "71", "SubInstance" : "grp_fused_conv_block_3_fu_104", "Port" : "line_buf", "Inst_start_state" : "4", "Inst_end_state" : "5"}]}]},
	{"ID" : "68", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_read_mem_to_stream_fu_94", "Parent" : "67", "Child" : ["69"],
		"CDFG" : "read_mem_to_stream",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_AR", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "69", "SubInstance" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Port" : "gmem1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "in_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "s_main", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "69", "SubInstance" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Port" : "s_main", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "npix", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "69", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_read_mem_to_stream_fu_94.grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Parent" : "68", "Child" : ["70"],
		"CDFG" : "read_mem_to_stream_Pipeline_VITIS_LOOP_835_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "npix", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_R", "Type" : "RtlSignal"}]},
			{"Name" : "sext_ln835", "Type" : "None", "Direction" : "I"},
			{"Name" : "s_main", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "s_main_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_835_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "70", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_read_mem_to_stream_fu_94.grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62.flow_control_loop_pipe_sequential_init_U", "Parent" : "69"},
	{"ID" : "71", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104", "Parent" : "67", "Child" : ["72", "75", "85", "87", "89", "90", "91"],
		"CDFG" : "fused_conv_block_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "72", "Name" : "depthwise_3x3_stream_U0"},
			{"ID" : "75", "Name" : "pointwise_1x1_stream_4_U0"},
			{"ID" : "85", "Name" : "fused_conv_block_Block_entry_proc_5_U0"}],
		"OutputProcess" : [
			{"ID" : "72", "Name" : "depthwise_3x3_stream_U0"},
			{"ID" : "87", "Name" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_2_U0"}],
		"Port" : [
			{"Name" : "s_in", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "depthwise_3x3_stream_U0", "Port" : "s_in"}]},
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "87", "SubInstance" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_2_U0", "Port" : "s_out"}]},
			{"Name" : "dw_weights", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "depthwise_3x3_stream_U0", "Port" : "weights"}]},
			{"Name" : "dw_bias", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "depthwise_3x3_stream_U0", "Port" : "bias"}]},
			{"Name" : "pw_weights", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "75", "SubInstance" : "pointwise_1x1_stream_4_U0", "Port" : "weights"}]},
			{"Name" : "pw_bias", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "75", "SubInstance" : "pointwise_1x1_stream_4_U0", "Port" : "bias"}]},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "72", "SubInstance" : "depthwise_3x3_stream_U0", "Port" : "line_buf"}]}]},
	{"ID" : "72", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.depthwise_3x3_stream_U0", "Parent" : "71", "Child" : ["73", "74"],
		"CDFG" : "depthwise_3x3_stream",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "s_in", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_in_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "temp_stream", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["75"], "DependentChan" : "89", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "weights", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "bias", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_447_6", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state22", "LastState" : ["ap_ST_fsm_state25"], "QuitState" : ["ap_ST_fsm_state22"], "PreState" : ["ap_ST_fsm_state21"], "PostState" : ["ap_ST_fsm_state21"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_446_5", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state21", "LastState" : ["ap_ST_fsm_state22"], "QuitState" : ["ap_ST_fsm_state21"], "PreState" : ["ap_ST_fsm_state20"], "PostState" : ["ap_ST_fsm_state19"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_436_4", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state19", "LastState" : ["ap_ST_fsm_state21"], "QuitState" : ["ap_ST_fsm_state19"], "PreState" : ["ap_ST_fsm_state18"], "PostState" : ["ap_ST_fsm_state26"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_415_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state33"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state2"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_414_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "73", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.depthwise_3x3_stream_U0.outp_U", "Parent" : "72"},
	{"ID" : "74", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.depthwise_3x3_stream_U0.mul_16s_9s_25_1_1_U97", "Parent" : "72"},
	{"ID" : "75", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.pointwise_1x1_stream_4_U0", "Parent" : "71", "Child" : ["76", "77", "78", "79", "81", "83", "84"],
		"CDFG" : "pointwise_1x1_stream_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "temp_stream", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["72"], "DependentChan" : "89", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "temp_stream2", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["87"], "DependentChan" : "90", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "weights", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "bias", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "79", "SubInstance" : "grp_pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_515_2_fu_584", "Port" : "bias", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_521_3_VITIS_LOOP_526_4", "PipelineType" : "pipeline",
				"LoopDec" : {"FSMBitwidth" : "23", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "PreState" : ["ap_ST_fsm_state9"], "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "PostState" : ["ap_ST_fsm_state14"]}},
			{"Name" : "VITIS_LOOP_500_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "23", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state24"], "QuitState" : ["ap_ST_fsm_pp0_stage2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_pp0_stage0"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "76", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.pointwise_1x1_stream_4_U0.p_U", "Parent" : "75"},
	{"ID" : "77", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.pointwise_1x1_stream_4_U0.local_out_U", "Parent" : "75"},
	{"ID" : "78", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.pointwise_1x1_stream_4_U0.o_U", "Parent" : "75"},
	{"ID" : "79", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.pointwise_1x1_stream_4_U0.grp_pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_515_2_fu_584", "Parent" : "75", "Child" : ["80"],
		"CDFG" : "pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_515_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "bias", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "local_out", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_515_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "80", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.pointwise_1x1_stream_4_U0.grp_pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_515_2_fu_584.flow_control_loop_pipe_sequential_init_U", "Parent" : "79"},
	{"ID" : "81", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.pointwise_1x1_stream_4_U0.grp_pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_540_5_fu_591", "Parent" : "75", "Child" : ["82"],
		"CDFG" : "pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_540_5",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "local_out", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "o", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_540_5", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "82", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.pointwise_1x1_stream_4_U0.grp_pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_540_5_fu_591.flow_control_loop_pipe_sequential_init_U", "Parent" : "81"},
	{"ID" : "83", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.pointwise_1x1_stream_4_U0.mul_31ns_31ns_32_1_1_U110", "Parent" : "75"},
	{"ID" : "84", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.pointwise_1x1_stream_4_U0.mul_16s_9s_25_1_1_U111", "Parent" : "75"},
	{"ID" : "85", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.fused_conv_block_Block_entry_proc_5_U0", "Parent" : "71", "Child" : ["86"],
		"CDFG" : "fused_conv_block_Block_entry_proc_5",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "86", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.fused_conv_block_Block_entry_proc_5_U0.mul_31ns_31ns_32_1_1_U118", "Parent" : "85"},
	{"ID" : "87", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.fused_conv_block_Loop_VITIS_LOOP_685_1_proc_2_U0", "Parent" : "71", "Child" : ["88"],
		"CDFG" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["85"], "DependentChan" : "91", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "temp_stream2", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["75"], "DependentChan" : "90", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "s_out_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_685_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "88", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.fused_conv_block_Loop_VITIS_LOOP_685_1_proc_2_U0.flow_control_loop_pipe_U", "Parent" : "87"},
	{"ID" : "89", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.temp_stream_U", "Parent" : "71"},
	{"ID" : "90", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.temp_stream2_U", "Parent" : "71"},
	{"ID" : "91", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_fused_conv_block_3_fu_104.mul_loc_channel_U", "Parent" : "71"},
	{"ID" : "92", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_write_stream_to_mem_fu_122", "Parent" : "67", "Child" : ["93"],
		"CDFG" : "write_stream_to_mem",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "93", "SubInstance" : "grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65", "Port" : "s_out", "Inst_start_state" : "3", "Inst_end_state" : "4"}]},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem1_blk_n_B", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "93", "SubInstance" : "grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65", "Port" : "gmem1", "Inst_start_state" : "3", "Inst_end_state" : "4"}]},
			{"Name" : "out_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "npix", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "93", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_write_stream_to_mem_fu_122.grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65", "Parent" : "92", "Child" : ["94"],
		"CDFG" : "write_stream_to_mem_Pipeline_VITIS_LOOP_856_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "npix", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_W", "Type" : "RtlSignal"}]},
			{"Name" : "sext_ln856", "Type" : "None", "Direction" : "I"},
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_out_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_856_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "94", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.grp_write_stream_to_mem_fu_122.grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65.flow_control_loop_pipe_sequential_init_U", "Parent" : "93"},
	{"ID" : "95", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.mul_31ns_31ns_32_1_1_U136", "Parent" : "67"},
	{"ID" : "96", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.s_in_fifo_U", "Parent" : "67"},
	{"ID" : "97", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_layer_ddr_to_ddr_16_16_s_fu_324.s_out_fifo_U", "Parent" : "67"},
	{"ID" : "98", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352", "Parent" : "0", "Child" : ["99", "102", "104", "125", "128", "129", "130", "131", "132"],
		"CDFG" : "run_concat_layer_ddr_16_16_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "99", "SubInstance" : "grp_read_mem_to_stream_fu_116", "Port" : "gmem1", "Inst_start_state" : "4", "Inst_end_state" : "5"},
					{"ID" : "125", "SubInstance" : "grp_write_stream_to_mem_fu_153", "Port" : "gmem1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "main_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "skip_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "out_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "dw_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "104", "SubInstance" : "grp_fused_conv_block_1_fu_135", "Port" : "dw_weights", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "dw_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "104", "SubInstance" : "grp_fused_conv_block_1_fu_135", "Port" : "dw_bias", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "pw_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "104", "SubInstance" : "grp_fused_conv_block_1_fu_135", "Port" : "pw_weights", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "pw_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "104", "SubInstance" : "grp_fused_conv_block_1_fu_135", "Port" : "pw_bias", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "104", "SubInstance" : "grp_fused_conv_block_1_fu_135", "Port" : "line_buf", "Inst_start_state" : "8", "Inst_end_state" : "9"}]}]},
	{"ID" : "99", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_read_mem_to_stream_fu_116", "Parent" : "98", "Child" : ["100"],
		"CDFG" : "read_mem_to_stream",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_AR", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "100", "SubInstance" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Port" : "gmem1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "in_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "s_main", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "100", "SubInstance" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Port" : "s_main", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "npix", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "100", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_read_mem_to_stream_fu_116.grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Parent" : "99", "Child" : ["101"],
		"CDFG" : "read_mem_to_stream_Pipeline_VITIS_LOOP_835_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "npix", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_R", "Type" : "RtlSignal"}]},
			{"Name" : "sext_ln835", "Type" : "None", "Direction" : "I"},
			{"Name" : "s_main", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "s_main_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_835_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "101", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_read_mem_to_stream_fu_116.grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62.flow_control_loop_pipe_sequential_init_U", "Parent" : "100"},
	{"ID" : "102", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_concat_op_fu_127", "Parent" : "98", "Child" : ["103"],
		"CDFG" : "concat_op",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "s_main", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_main_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "s_skip", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_skip_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "s_sum", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "s_sum_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "n", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_876_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "103", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_concat_op_fu_127.flow_control_loop_pipe_sequential_init_U", "Parent" : "102"},
	{"ID" : "104", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135", "Parent" : "98", "Child" : ["105", "108", "118", "120", "122", "123", "124"],
		"CDFG" : "fused_conv_block_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "105", "Name" : "depthwise_3x3_stream_86_U0"},
			{"ID" : "108", "Name" : "pointwise_1x1_stream_2_U0"},
			{"ID" : "118", "Name" : "fused_conv_block_Block_entry_proc_4_U0"}],
		"OutputProcess" : [
			{"ID" : "105", "Name" : "depthwise_3x3_stream_86_U0"},
			{"ID" : "120", "Name" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_1_U0"}],
		"Port" : [
			{"Name" : "s_sum", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "105", "SubInstance" : "depthwise_3x3_stream_86_U0", "Port" : "s_sum"}]},
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "120", "SubInstance" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_1_U0", "Port" : "s_out"}]},
			{"Name" : "dw_weights", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "105", "SubInstance" : "depthwise_3x3_stream_86_U0", "Port" : "weights"}]},
			{"Name" : "dw_bias", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "105", "SubInstance" : "depthwise_3x3_stream_86_U0", "Port" : "bias"}]},
			{"Name" : "pw_weights", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "108", "SubInstance" : "pointwise_1x1_stream_2_U0", "Port" : "weights"}]},
			{"Name" : "pw_bias", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "108", "SubInstance" : "pointwise_1x1_stream_2_U0", "Port" : "bias"}]},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "105", "SubInstance" : "depthwise_3x3_stream_86_U0", "Port" : "line_buf"}]}]},
	{"ID" : "105", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.depthwise_3x3_stream_86_U0", "Parent" : "104", "Child" : ["106", "107"],
		"CDFG" : "depthwise_3x3_stream_86",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "s_sum", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_sum_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "temp_stream", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["108"], "DependentChan" : "122", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "weights", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "bias", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_447_6", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state22", "LastState" : ["ap_ST_fsm_state25"], "QuitState" : ["ap_ST_fsm_state22"], "PreState" : ["ap_ST_fsm_state21"], "PostState" : ["ap_ST_fsm_state21"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_446_5", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state21", "LastState" : ["ap_ST_fsm_state22"], "QuitState" : ["ap_ST_fsm_state21"], "PreState" : ["ap_ST_fsm_state20"], "PostState" : ["ap_ST_fsm_state19"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_436_4", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state19", "LastState" : ["ap_ST_fsm_state21"], "QuitState" : ["ap_ST_fsm_state19"], "PreState" : ["ap_ST_fsm_state18"], "PostState" : ["ap_ST_fsm_state26"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_415_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state33"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state2"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_414_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "106", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.depthwise_3x3_stream_86_U0.outp_U", "Parent" : "105"},
	{"ID" : "107", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.depthwise_3x3_stream_86_U0.mul_16s_9s_25_1_1_U153", "Parent" : "105"},
	{"ID" : "108", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.pointwise_1x1_stream_2_U0", "Parent" : "104", "Child" : ["109", "110", "111", "112", "114", "116", "117"],
		"CDFG" : "pointwise_1x1_stream_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "temp_stream", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["105"], "DependentChan" : "122", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "temp_stream2", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["120"], "DependentChan" : "123", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "weights", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "bias", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "112", "SubInstance" : "grp_pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_515_2_fu_584", "Port" : "bias", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_521_3_VITIS_LOOP_526_4", "PipelineType" : "pipeline",
				"LoopDec" : {"FSMBitwidth" : "23", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "PreState" : ["ap_ST_fsm_state9"], "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "PostState" : ["ap_ST_fsm_state14"]}},
			{"Name" : "VITIS_LOOP_500_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "23", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state24"], "QuitState" : ["ap_ST_fsm_pp0_stage2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_pp0_stage0"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "109", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.pointwise_1x1_stream_2_U0.p_U", "Parent" : "108"},
	{"ID" : "110", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.pointwise_1x1_stream_2_U0.local_out_U", "Parent" : "108"},
	{"ID" : "111", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.pointwise_1x1_stream_2_U0.o_U", "Parent" : "108"},
	{"ID" : "112", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.pointwise_1x1_stream_2_U0.grp_pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_515_2_fu_584", "Parent" : "108", "Child" : ["113"],
		"CDFG" : "pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_515_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "bias", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "local_out", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_515_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "113", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.pointwise_1x1_stream_2_U0.grp_pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_515_2_fu_584.flow_control_loop_pipe_sequential_init_U", "Parent" : "112"},
	{"ID" : "114", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.pointwise_1x1_stream_2_U0.grp_pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_540_5_fu_591", "Parent" : "108", "Child" : ["115"],
		"CDFG" : "pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_540_5",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "local_out", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "o", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_540_5", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "115", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.pointwise_1x1_stream_2_U0.grp_pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_540_5_fu_591.flow_control_loop_pipe_sequential_init_U", "Parent" : "114"},
	{"ID" : "116", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.pointwise_1x1_stream_2_U0.mul_31ns_31ns_32_1_1_U165", "Parent" : "108"},
	{"ID" : "117", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.pointwise_1x1_stream_2_U0.mul_16s_9s_25_1_1_U166", "Parent" : "108"},
	{"ID" : "118", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.fused_conv_block_Block_entry_proc_4_U0", "Parent" : "104", "Child" : ["119"],
		"CDFG" : "fused_conv_block_Block_entry_proc_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "119", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.fused_conv_block_Block_entry_proc_4_U0.mul_31ns_31ns_32_1_1_U173", "Parent" : "118"},
	{"ID" : "120", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.fused_conv_block_Loop_VITIS_LOOP_685_1_proc_1_U0", "Parent" : "104", "Child" : ["121"],
		"CDFG" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["118"], "DependentChan" : "124", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "temp_stream2", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["108"], "DependentChan" : "123", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "s_out_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_685_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "121", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.fused_conv_block_Loop_VITIS_LOOP_685_1_proc_1_U0.flow_control_loop_pipe_U", "Parent" : "120"},
	{"ID" : "122", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.temp_stream_U", "Parent" : "104"},
	{"ID" : "123", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.temp_stream2_U", "Parent" : "104"},
	{"ID" : "124", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_fused_conv_block_1_fu_135.mul_loc_channel_U", "Parent" : "104"},
	{"ID" : "125", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_write_stream_to_mem_fu_153", "Parent" : "98", "Child" : ["126"],
		"CDFG" : "write_stream_to_mem",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "126", "SubInstance" : "grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65", "Port" : "s_out", "Inst_start_state" : "3", "Inst_end_state" : "4"}]},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem1_blk_n_B", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "126", "SubInstance" : "grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65", "Port" : "gmem1", "Inst_start_state" : "3", "Inst_end_state" : "4"}]},
			{"Name" : "out_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "npix", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "126", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_write_stream_to_mem_fu_153.grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65", "Parent" : "125", "Child" : ["127"],
		"CDFG" : "write_stream_to_mem_Pipeline_VITIS_LOOP_856_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "npix", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_W", "Type" : "RtlSignal"}]},
			{"Name" : "sext_ln856", "Type" : "None", "Direction" : "I"},
			{"Name" : "s_out", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_out_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_856_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "127", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.grp_write_stream_to_mem_fu_153.grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65.flow_control_loop_pipe_sequential_init_U", "Parent" : "126"},
	{"ID" : "128", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.mul_31ns_31ns_32_1_1_U191", "Parent" : "98"},
	{"ID" : "129", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.s_main_fifo_U", "Parent" : "98"},
	{"ID" : "130", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.s_skip_fifo_U", "Parent" : "98"},
	{"ID" : "131", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.s_sum_fifo_U", "Parent" : "98"},
	{"ID" : "132", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_concat_layer_ddr_16_16_s_fu_352.s_out_fifo_U", "Parent" : "98"},
	{"ID" : "133", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377", "Parent" : "0", "Child" : ["134", "137", "139", "167", "178", "179", "180", "181", "182"],
		"CDFG" : "run_curve_layer_ddr_16_3_s",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "134", "SubInstance" : "grp_read_mem_to_stream_fu_120", "Port" : "gmem1", "Inst_start_state" : "4", "Inst_end_state" : "5"},
					{"ID" : "167", "SubInstance" : "grp_curve_to_buf_fu_157", "Port" : "gmem1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "main_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "skip_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "out_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "e_conv7_depth_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "139", "SubInstance" : "grp_fused_conv_block_fu_139", "Port" : "e_conv7_depth_b", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "e_conv7_depth_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "139", "SubInstance" : "grp_fused_conv_block_fu_139", "Port" : "e_conv7_depth_w", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "139", "SubInstance" : "grp_fused_conv_block_fu_139", "Port" : "line_buf", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "e_conv7_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "139", "SubInstance" : "grp_fused_conv_block_fu_139", "Port" : "e_conv7_point_b", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "e_conv7_point_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "139", "SubInstance" : "grp_fused_conv_block_fu_139", "Port" : "e_conv7_point_w", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "tanh_table", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "167", "SubInstance" : "grp_curve_to_buf_fu_157", "Port" : "tanh_table", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "rgb_gain", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "167", "SubInstance" : "grp_curve_to_buf_fu_157", "Port" : "rgb_gain", "Inst_start_state" : "10", "Inst_end_state" : "11"}]}]},
	{"ID" : "134", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_read_mem_to_stream_fu_120", "Parent" : "133", "Child" : ["135"],
		"CDFG" : "read_mem_to_stream",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_AR", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "135", "SubInstance" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Port" : "gmem1", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "in_ddr", "Type" : "None", "Direction" : "I"},
			{"Name" : "s_main", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "135", "SubInstance" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Port" : "s_main", "Inst_start_state" : "10", "Inst_end_state" : "11"}]},
			{"Name" : "npix", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "135", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_read_mem_to_stream_fu_120.grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62", "Parent" : "134", "Child" : ["136"],
		"CDFG" : "read_mem_to_stream_Pipeline_VITIS_LOOP_835_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "npix", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_R", "Type" : "RtlSignal"}]},
			{"Name" : "sext_ln835", "Type" : "None", "Direction" : "I"},
			{"Name" : "s_main", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "s_main_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_835_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "2", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "136", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_read_mem_to_stream_fu_120.grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62.flow_control_loop_pipe_sequential_init_U", "Parent" : "135"},
	{"ID" : "137", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_concat_op_fu_131", "Parent" : "133", "Child" : ["138"],
		"CDFG" : "concat_op",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "s_main", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_main_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "s_skip", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_skip_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "s_sum", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "s_sum_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "n", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_876_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "138", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_concat_op_fu_131.flow_control_loop_pipe_sequential_init_U", "Parent" : "137"},
	{"ID" : "139", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139", "Parent" : "133", "Child" : ["140", "145", "157", "159", "161", "162", "163", "164", "165", "166"],
		"CDFG" : "fused_conv_block",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "Dataflow", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "1",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "1",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"InputProcess" : [
			{"ID" : "140", "Name" : "depthwise_3x3_stream_8_U0"},
			{"ID" : "157", "Name" : "fused_conv_block_Block_entry_proc_U0"}],
		"OutputProcess" : [
			{"ID" : "140", "Name" : "depthwise_3x3_stream_8_U0"},
			{"ID" : "159", "Name" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_U0"}],
		"Port" : [
			{"Name" : "s_sum", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "140", "SubInstance" : "depthwise_3x3_stream_8_U0", "Port" : "s_sum"}]},
			{"Name" : "s_curve_pw", "Type" : "Fifo", "Direction" : "O",
				"SubConnect" : [
					{"ID" : "159", "SubInstance" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_U0", "Port" : "s_curve_pw"}]},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "e_conv7_depth_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "140", "SubInstance" : "depthwise_3x3_stream_8_U0", "Port" : "e_conv7_depth_b"}]},
			{"Name" : "e_conv7_depth_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "140", "SubInstance" : "depthwise_3x3_stream_8_U0", "Port" : "e_conv7_depth_w"}]},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "140", "SubInstance" : "depthwise_3x3_stream_8_U0", "Port" : "line_buf"}]},
			{"Name" : "e_conv7_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "145", "SubInstance" : "pointwise_1x1_stream_U0", "Port" : "e_conv7_point_b"}]},
			{"Name" : "e_conv7_point_w", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "145", "SubInstance" : "pointwise_1x1_stream_U0", "Port" : "e_conv7_point_w"}]}]},
	{"ID" : "140", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.depthwise_3x3_stream_8_U0", "Parent" : "139", "Child" : ["141", "142", "143", "144"],
		"CDFG" : "depthwise_3x3_stream_8",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "1",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "s_sum", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_sum_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "temp_stream", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["145"], "DependentChan" : "161", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"},
			{"Name" : "line_buf", "Type" : "Memory", "Direction" : "IO"},
			{"Name" : "height_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["145"], "DependentChan" : "162", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "width_c", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["145"], "DependentChan" : "163", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_c_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "e_conv7_depth_b", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "e_conv7_depth_w", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_447_6", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state22", "LastState" : ["ap_ST_fsm_state25"], "QuitState" : ["ap_ST_fsm_state22"], "PreState" : ["ap_ST_fsm_state21"], "PostState" : ["ap_ST_fsm_state21"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_446_5", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state21", "LastState" : ["ap_ST_fsm_state22"], "QuitState" : ["ap_ST_fsm_state21"], "PreState" : ["ap_ST_fsm_state20"], "PostState" : ["ap_ST_fsm_state19"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_436_4", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state19", "LastState" : ["ap_ST_fsm_state21"], "QuitState" : ["ap_ST_fsm_state19"], "PreState" : ["ap_ST_fsm_state18"], "PostState" : ["ap_ST_fsm_state26"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_415_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state33"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state2"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_414_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "33", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state3"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "141", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.depthwise_3x3_stream_8_U0.e_conv7_depth_b_U", "Parent" : "140"},
	{"ID" : "142", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.depthwise_3x3_stream_8_U0.e_conv7_depth_w_U", "Parent" : "140"},
	{"ID" : "143", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.depthwise_3x3_stream_8_U0.outp_U", "Parent" : "140"},
	{"ID" : "144", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.depthwise_3x3_stream_8_U0.mul_16s_8s_24_1_1_U207", "Parent" : "140"},
	{"ID" : "145", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0", "Parent" : "139", "Child" : ["146", "147", "148", "149", "150", "153", "155", "156"],
		"CDFG" : "pointwise_1x1_stream",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"StartSource" : "140",
		"StartFifo" : "start_for_pointwise_1x1_stream_U0_U",
		"Port" : [
			{"Name" : "temp_stream", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["140"], "DependentChan" : "161", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "temp_stream2", "Type" : "Fifo", "Direction" : "O", "DependentProc" : ["159"], "DependentChan" : "164", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "height", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["140"], "DependentChan" : "162", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "height_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "width", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["140"], "DependentChan" : "163", "DependentChanDepth" : "2", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "width_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "e_conv7_point_b", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "150", "SubInstance" : "grp_pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2_fu_598", "Port" : "e_conv7_point_b", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "e_conv7_point_w", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_521_3_VITIS_LOOP_526_4", "PipelineType" : "pipeline",
				"LoopDec" : {"FSMBitwidth" : "23", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "PreState" : ["ap_ST_fsm_state9"], "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "PostState" : ["ap_ST_fsm_state14"]}},
			{"Name" : "VITIS_LOOP_500_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "23", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state24"], "QuitState" : ["ap_ST_fsm_pp0_stage2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_pp0_stage0"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "146", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0.e_conv7_point_w_U", "Parent" : "145"},
	{"ID" : "147", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0.p_U", "Parent" : "145"},
	{"ID" : "148", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0.local_out_U", "Parent" : "145"},
	{"ID" : "149", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0.o_U", "Parent" : "145"},
	{"ID" : "150", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0.grp_pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2_fu_598", "Parent" : "145", "Child" : ["151", "152"],
		"CDFG" : "pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "local_out", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "e_conv7_point_b", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_515_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "151", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0.grp_pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2_fu_598.e_conv7_point_b_U", "Parent" : "150"},
	{"ID" : "152", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0.grp_pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2_fu_598.flow_control_loop_pipe_sequential_init_U", "Parent" : "150"},
	{"ID" : "153", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0.grp_pointwise_1x1_stream_Pipeline_VITIS_LOOP_540_5_fu_605", "Parent" : "145", "Child" : ["154"],
		"CDFG" : "pointwise_1x1_stream_Pipeline_VITIS_LOOP_540_5",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "18",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "local_out", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "o", "Type" : "Memory", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_540_5", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "154", "Level" : "5", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0.grp_pointwise_1x1_stream_Pipeline_VITIS_LOOP_540_5_fu_605.flow_control_loop_pipe_sequential_init_U", "Parent" : "153"},
	{"ID" : "155", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0.mul_31ns_31ns_32_1_1_U221", "Parent" : "145"},
	{"ID" : "156", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.pointwise_1x1_stream_U0.mul_16s_7s_23_1_1_U222", "Parent" : "145"},
	{"ID" : "157", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.fused_conv_block_Block_entry_proc_U0", "Parent" : "139", "Child" : ["158"],
		"CDFG" : "fused_conv_block_Block_entry_proc",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "1",
		"VariableLatency" : "0", "ExactLatency" : "0", "EstimateLatencyMin" : "0", "EstimateLatencyMax" : "0",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "158", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.fused_conv_block_Block_entry_proc_U0.mul_31ns_31ns_32_1_1_U229", "Parent" : "157"},
	{"ID" : "159", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.fused_conv_block_Loop_VITIS_LOOP_685_1_proc_U0", "Parent" : "139", "Child" : ["160"],
		"CDFG" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "1", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "1",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_read", "Type" : "None", "Direction" : "I", "DependentProc" : ["157"], "DependentChan" : "165", "DependentChanDepth" : "3", "DependentChanType" : "1"},
			{"Name" : "temp_stream2", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["145"], "DependentChan" : "164", "DependentChanDepth" : "4", "DependentChanType" : "0",
				"BlockSignal" : [
					{"Name" : "temp_stream2_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "s_curve_pw", "Type" : "Fifo", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "s_curve_pw_blk_n", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_685_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "1"}}]},
	{"ID" : "160", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.fused_conv_block_Loop_VITIS_LOOP_685_1_proc_U0.flow_control_loop_pipe_U", "Parent" : "159"},
	{"ID" : "161", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.temp_stream_U", "Parent" : "139"},
	{"ID" : "162", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.height_c_U", "Parent" : "139"},
	{"ID" : "163", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.width_c_U", "Parent" : "139"},
	{"ID" : "164", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.temp_stream2_U", "Parent" : "139"},
	{"ID" : "165", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.mul_loc_channel_U", "Parent" : "139"},
	{"ID" : "166", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_fused_conv_block_fu_139.start_for_pointwise_1x1_stream_U0_U", "Parent" : "139"},
	{"ID" : "167", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_curve_to_buf_fu_157", "Parent" : "133", "Child" : ["168", "169", "177"],
		"CDFG" : "curve_to_buf",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "10", "EstimateLatencyMax" : "157034741761",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "s_curve_pw", "Type" : "Fifo", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "169", "SubInstance" : "grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206", "Port" : "s_curve_pw", "Inst_start_state" : "3", "Inst_end_state" : "4"}]},
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem1_blk_n_W", "Type" : "RtlSignal"},
					{"Name" : "gmem1_blk_n_B", "Type" : "RtlSignal"}]},
			{"Name" : "curve_buf", "Type" : "None", "Direction" : "I"},
			{"Name" : "npix", "Type" : "None", "Direction" : "I"},
			{"Name" : "tanh_table", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "169", "SubInstance" : "grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206", "Port" : "tanh_table", "Inst_start_state" : "3", "Inst_end_state" : "4"}]},
			{"Name" : "rgb_gain", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "169", "SubInstance" : "grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206", "Port" : "rgb_gain", "Inst_start_state" : "3", "Inst_end_state" : "4"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_732_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "13", "FirstState" : "ap_ST_fsm_state3", "LastState" : ["ap_ST_fsm_state4"], "QuitState" : ["ap_ST_fsm_state3"], "PreState" : ["ap_ST_fsm_state2"], "PostState" : ["ap_ST_fsm_state5"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_747_5", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "13", "FirstState" : "ap_ST_fsm_state6", "LastState" : ["ap_ST_fsm_state13"], "QuitState" : ["ap_ST_fsm_state6"], "PreState" : ["ap_ST_fsm_state5"], "PostState" : ["ap_ST_fsm_state5"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_745_4", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "13", "FirstState" : "ap_ST_fsm_state5", "LastState" : ["ap_ST_fsm_state6"], "QuitState" : ["ap_ST_fsm_state5"], "PreState" : ["ap_ST_fsm_state3"], "PostState" : ["ap_ST_fsm_state2"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_727_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "13", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state5"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "168", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_curve_to_buf_fu_157.local_buf_U", "Parent" : "167"},
	{"ID" : "169", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_curve_to_buf_fu_157.grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206", "Parent" : "167", "Child" : ["170", "171", "172", "173", "174", "175", "176"],
		"CDFG" : "curve_to_buf_Pipeline_VITIS_LOOP_735_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "10", "EstimateLatencyMax" : "10",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "zext_ln735", "Type" : "None", "Direction" : "I"},
			{"Name" : "local_buf", "Type" : "Memory", "Direction" : "O"},
			{"Name" : "s_curve_pw", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_curve_pw_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "tanh_table", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "rgb_gain", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_735_3", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter6", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter6", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "170", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_curve_to_buf_fu_157.grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206.tanh_table_U", "Parent" : "169"},
	{"ID" : "171", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_curve_to_buf_fu_157.grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206.rgb_gain_U", "Parent" : "169"},
	{"ID" : "172", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_curve_to_buf_fu_157.grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206.sparsemux_7_2_16_1_1_U246", "Parent" : "169"},
	{"ID" : "173", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_curve_to_buf_fu_157.grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206.mul_16s_10s_26_1_1_U247", "Parent" : "169"},
	{"ID" : "174", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_curve_to_buf_fu_157.grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206.sparsemux_9_3_16_1_1_U248", "Parent" : "169"},
	{"ID" : "175", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_curve_to_buf_fu_157.grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206.mul_16s_9ns_25_1_1_U249", "Parent" : "169"},
	{"ID" : "176", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_curve_to_buf_fu_157.grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206.flow_control_loop_pipe_sequential_init_U", "Parent" : "169"},
	{"ID" : "177", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.grp_curve_to_buf_fu_157.partset_128ns_128ns_16ns_32ns_128_1_1_U259", "Parent" : "167"},
	{"ID" : "178", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.mul_31ns_31ns_32_1_1_U265", "Parent" : "133"},
	{"ID" : "179", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.s_main_fifo_U", "Parent" : "133"},
	{"ID" : "180", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.s_skip_fifo_U", "Parent" : "133"},
	{"ID" : "181", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.s_sum_fifo_U", "Parent" : "133"},
	{"ID" : "182", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_run_curve_layer_ddr_16_3_s_fu_377.s_curve_pw_fifo_U", "Parent" : "133"},
	{"ID" : "183", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402", "Parent" : "0", "Child" : ["184", "199", "206", "213", "219", "220"],
		"CDFG" : "upsample_and_enhance",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "184", "SubInstance" : "grp_upsample_curves_fu_135", "Port" : "gmem1", "Inst_start_state" : "1", "Inst_end_state" : "2"}]},
			{"Name" : "curve_low", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem2", "Type" : "MAXI", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "184", "SubInstance" : "grp_upsample_curves_fu_135", "Port" : "gmem2", "Inst_start_state" : "1", "Inst_end_state" : "2"},
					{"ID" : "199", "SubInstance" : "grp_input_to_img_buf_fu_155", "Port" : "gmem2", "Inst_start_state" : "3", "Inst_end_state" : "4"},
					{"ID" : "206", "SubInstance" : "grp_enhance_image_fu_168", "Port" : "gmem2", "Inst_start_state" : "5", "Inst_end_state" : "6"},
					{"ID" : "213", "SubInstance" : "grp_upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2_fu_178", "Port" : "gmem2", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "curve_high", "Type" : "None", "Direction" : "I"},
			{"Name" : "img_buf", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem0", "Type" : "MAXI", "Direction" : "IO",
				"BlockSignal" : [
					{"Name" : "gmem0_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem0_blk_n_B", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "199", "SubInstance" : "grp_input_to_img_buf_fu_155", "Port" : "gmem0", "Inst_start_state" : "3", "Inst_end_state" : "4"},
					{"ID" : "213", "SubInstance" : "grp_upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2_fu_178", "Port" : "gmem0", "Inst_start_state" : "8", "Inst_end_state" : "9"}]},
			{"Name" : "in_img", "Type" : "None", "Direction" : "I"},
			{"Name" : "out_img", "Type" : "None", "Direction" : "I"},
			{"Name" : "low_h", "Type" : "None", "Direction" : "I"},
			{"Name" : "low_w", "Type" : "None", "Direction" : "I"},
			{"Name" : "high_h", "Type" : "None", "Direction" : "I"},
			{"Name" : "high_w", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "184", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135", "Parent" : "183", "Child" : ["185", "186", "187", "188", "194", "195", "196", "197", "198"],
		"CDFG" : "upsample_curves",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "80", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem1", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem1_blk_n_AR", "Type" : "RtlSignal"},
					{"Name" : "gmem1_blk_n_R", "Type" : "RtlSignal"}]},
			{"Name" : "curve_buf_low", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem2", "Type" : "MAXI", "Direction" : "IO",
				"SubConnect" : [
					{"ID" : "188", "SubInstance" : "grp_upsample_curves_Pipeline_VITIS_LOOP_249_4_fu_254", "Port" : "gmem2", "Inst_start_state" : "53", "Inst_end_state" : "65"}]},
			{"Name" : "curve_buf_high", "Type" : "None", "Direction" : "I"},
			{"Name" : "low_h", "Type" : "None", "Direction" : "I"},
			{"Name" : "low_w", "Type" : "None", "Direction" : "I"},
			{"Name" : "high_h", "Type" : "None", "Direction" : "I"},
			{"Name" : "high_w", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_241_3", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "65", "FirstState" : "ap_ST_fsm_state54", "LastState" : ["ap_ST_fsm_state64"], "QuitState" : ["ap_ST_fsm_state54"], "PreState" : ["ap_ST_fsm_state53"], "PostState" : ["ap_ST_fsm_state53"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_239_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "65", "FirstState" : "ap_ST_fsm_state53", "LastState" : ["ap_ST_fsm_state54"], "QuitState" : ["ap_ST_fsm_state53"], "PreState" : ["ap_ST_fsm_state52"], "PostState" : ["ap_ST_fsm_state65"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_229_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "65", "FirstState" : "ap_ST_fsm_state37", "LastState" : ["ap_ST_fsm_state65"], "QuitState" : ["ap_ST_fsm_state37"], "PreState" : ["ap_ST_fsm_state36"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "185", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.line_buf_1_1_U", "Parent" : "184"},
	{"ID" : "186", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.line_buf_1_U", "Parent" : "184"},
	{"ID" : "187", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.line_buf_2_U", "Parent" : "184"},
	{"ID" : "188", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.grp_upsample_curves_Pipeline_VITIS_LOOP_249_4_fu_254", "Parent" : "184", "Child" : ["189", "190", "191", "192", "193"],
		"CDFG" : "upsample_curves_Pipeline_VITIS_LOOP_249_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "26", "EstimateLatencyMax" : "23048",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "high_w", "Type" : "None", "Direction" : "I"},
			{"Name" : "scale_w", "Type" : "None", "Direction" : "I"},
			{"Name" : "low_w_cast", "Type" : "None", "Direction" : "I"},
			{"Name" : "empty", "Type" : "None", "Direction" : "I"},
			{"Name" : "phi_mul", "Type" : "None", "Direction" : "I"},
			{"Name" : "line_buf_1_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "curve_buf_high", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem2", "Type" : "MAXI", "Direction" : "IO",
				"BlockSignal" : [
					{"Name" : "gmem2_blk_n_AR", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_R", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_W", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_B", "Type" : "RtlSignal"}]},
			{"Name" : "line_buf_1", "Type" : "Memory", "Direction" : "I"},
			{"Name" : "line_buf_2", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_249_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "18", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage6", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage6_subdone", "QuitState" : "ap_ST_fsm_pp0_stage6", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage6_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "189", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.grp_upsample_curves_Pipeline_VITIS_LOOP_249_4_fu_254.sdiv_12ns_32ns_32_16_1_U277", "Parent" : "188"},
	{"ID" : "190", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.grp_upsample_curves_Pipeline_VITIS_LOOP_249_4_fu_254.partset_128ns_128ns_16ns_32ns_128_1_1_U278", "Parent" : "188"},
	{"ID" : "191", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.grp_upsample_curves_Pipeline_VITIS_LOOP_249_4_fu_254.partset_128ns_128ns_16ns_32ns_128_1_1_U279", "Parent" : "188"},
	{"ID" : "192", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.grp_upsample_curves_Pipeline_VITIS_LOOP_249_4_fu_254.partset_128ns_128ns_16ns_32ns_128_1_1_U280", "Parent" : "188"},
	{"ID" : "193", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.grp_upsample_curves_Pipeline_VITIS_LOOP_249_4_fu_254.flow_control_loop_pipe_sequential_init_U", "Parent" : "188"},
	{"ID" : "194", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.mul_31ns_11s_32_1_1_U292", "Parent" : "184"},
	{"ID" : "195", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.sdiv_32ns_32ns_32_36_seq_1_U293", "Parent" : "184"},
	{"ID" : "196", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.sdiv_32ns_32ns_32_36_seq_1_U294", "Parent" : "184"},
	{"ID" : "197", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.sdiv_11ns_32ns_32_15_seq_1_U295", "Parent" : "184"},
	{"ID" : "198", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_curves_fu_135.partselect_16ns_128ns_32ns_16_1_1_U296", "Parent" : "184"},
	{"ID" : "199", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_input_to_img_buf_fu_155", "Parent" : "183", "Child" : ["200", "204"],
		"CDFG" : "input_to_img_buf",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem0", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem0_blk_n_AR", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "200", "SubInstance" : "grp_input_to_img_buf_Pipeline_VITIS_LOOP_765_1_fu_180", "Port" : "gmem0", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "in_img", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem2", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem2_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_W", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_B", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "200", "SubInstance" : "grp_input_to_img_buf_Pipeline_VITIS_LOOP_765_1_fu_180", "Port" : "gmem2", "Inst_start_state" : "9", "Inst_end_state" : "10"}]},
			{"Name" : "img_buf", "Type" : "None", "Direction" : "I"},
			{"Name" : "npix", "Type" : "None", "Direction" : "I"}]},
	{"ID" : "200", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_input_to_img_buf_fu_155.grp_input_to_img_buf_Pipeline_VITIS_LOOP_765_1_fu_180", "Parent" : "199", "Child" : ["201", "202", "203"],
		"CDFG" : "input_to_img_buf_Pipeline_VITIS_LOOP_765_1",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "12", "EstimateLatencyMax" : "2764809",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "npix", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem0", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem0_blk_n_R", "Type" : "RtlSignal"}]},
			{"Name" : "sext_ln765", "Type" : "None", "Direction" : "I"},
			{"Name" : "img_buf", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem2", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem2_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_W", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_B", "Type" : "RtlSignal"}]},
			{"Name" : "p_0_025893_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026082_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026271_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026460_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026649_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026838_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_027027_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_027216_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "k_2_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "word_idx_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "zext_ln765_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_765_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "3", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter3", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter3", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "201", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_input_to_img_buf_fu_155.grp_input_to_img_buf_Pipeline_VITIS_LOOP_765_1_fu_180.mul_24ns_26ns_49_1_1_U310", "Parent" : "200"},
	{"ID" : "202", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_input_to_img_buf_fu_155.grp_input_to_img_buf_Pipeline_VITIS_LOOP_765_1_fu_180.mul_24ns_26ns_49_1_1_U311", "Parent" : "200"},
	{"ID" : "203", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_input_to_img_buf_fu_155.grp_input_to_img_buf_Pipeline_VITIS_LOOP_765_1_fu_180.flow_control_loop_pipe_sequential_init_U", "Parent" : "200"},
	{"ID" : "204", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_input_to_img_buf_fu_155.grp_input_to_img_buf_Pipeline_VITIS_LOOP_788_3_fu_203", "Parent" : "199", "Child" : ["205"],
		"CDFG" : "input_to_img_buf_Pipeline_VITIS_LOOP_788_3",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "-1", "EstimateLatencyMax" : "-1",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "p_0_025893_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_0_026082_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_0_026271_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_0_026460_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_0_026649_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_0_026838_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_0_027027_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln765_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_0_025885_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026074_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026263_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026452_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026641_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026830_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_027019_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_788_3", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "205", "Level" : "4", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_input_to_img_buf_fu_155.grp_input_to_img_buf_Pipeline_VITIS_LOOP_788_3_fu_203.flow_control_loop_pipe_sequential_init_U", "Parent" : "204"},
	{"ID" : "206", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_enhance_image_fu_168", "Parent" : "183", "Child" : ["207", "208", "209", "210", "211", "212"],
		"CDFG" : "enhance_image",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "20", "EstimateLatencyMax" : "56332801",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "gmem2", "Type" : "MAXI", "Direction" : "IO",
				"BlockSignal" : [
					{"Name" : "gmem2_blk_n_AR", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_R", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_W", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_B", "Type" : "RtlSignal"}]},
			{"Name" : "img_buf", "Type" : "None", "Direction" : "I"},
			{"Name" : "curve_buf", "Type" : "None", "Direction" : "I"},
			{"Name" : "height", "Type" : "None", "Direction" : "I"},
			{"Name" : "width", "Type" : "None", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_577_3", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "22", "FirstState" : "ap_ST_fsm_state14", "LastState" : ["ap_ST_fsm_state15"], "QuitState" : ["ap_ST_fsm_state14"], "PreState" : ["ap_ST_fsm_state13"], "PostState" : ["ap_ST_fsm_state13"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_562_2", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "22", "FirstState" : "ap_ST_fsm_state13", "LastState" : ["ap_ST_fsm_state14"], "QuitState" : ["ap_ST_fsm_state13"], "PreState" : ["ap_ST_fsm_state12"], "PostState" : ["ap_ST_fsm_state16"], "OneDepthLoop" : "0", "OneStateBlock": ""}},
			{"Name" : "VITIS_LOOP_557_1", "PipelineType" : "no",
				"LoopDec" : {"FSMBitwidth" : "22", "FirstState" : "ap_ST_fsm_state2", "LastState" : ["ap_ST_fsm_state22"], "QuitState" : ["ap_ST_fsm_state2"], "PreState" : ["ap_ST_fsm_state1"], "PostState" : ["ap_ST_fsm_state1"], "OneDepthLoop" : "0", "OneStateBlock": ""}}]},
	{"ID" : "207", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_enhance_image_fu_168.mul_32s_17s_49_1_1_U349", "Parent" : "206"},
	{"ID" : "208", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_enhance_image_fu_168.mul_12ns_11ns_23_1_1_U350", "Parent" : "206"},
	{"ID" : "209", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_enhance_image_fu_168.partselect_16ns_128ns_32ns_16_1_1_U351", "Parent" : "206"},
	{"ID" : "210", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_enhance_image_fu_168.partselect_16ns_128ns_32ns_16_1_1_U352", "Parent" : "206"},
	{"ID" : "211", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_enhance_image_fu_168.mul_16s_16s_32_1_1_U353", "Parent" : "206"},
	{"ID" : "212", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_enhance_image_fu_168.partset_128ns_128ns_16ns_32ns_128_1_1_U354", "Parent" : "206"},
	{"ID" : "213", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2_fu_178", "Parent" : "183", "Child" : ["214", "215", "216", "217", "218"],
		"CDFG" : "upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "18", "EstimateLatencyMax" : "2764815",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "mul_ln807", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem0", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem0_blk_n_W", "Type" : "RtlSignal"}]},
			{"Name" : "sext_ln807", "Type" : "None", "Direction" : "I"},
			{"Name" : "high_w", "Type" : "None", "Direction" : "I"},
			{"Name" : "zext_ln973_1", "Type" : "None", "Direction" : "I"},
			{"Name" : "img_buf", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem2", "Type" : "MAXI", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "gmem2_blk_n_AR", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_R", "Type" : "RtlSignal"}]}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_807_1_VITIS_LOOP_809_2", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "3", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage2", "LastStateIter" : "ap_enable_reg_pp0_iter5", "LastStateBlock" : "ap_block_pp0_stage2_subdone", "QuitState" : "ap_ST_fsm_pp0_stage2", "QuitStateIter" : "ap_enable_reg_pp0_iter5", "QuitStateBlock" : "ap_block_pp0_stage2_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "214", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2_fu_178.partselect_16ns_128ns_32ns_16_1_1_U363", "Parent" : "213"},
	{"ID" : "215", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2_fu_178.partselect_16ns_128ns_32ns_16_1_1_U364", "Parent" : "213"},
	{"ID" : "216", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2_fu_178.partselect_16ns_128ns_32ns_16_1_1_U365", "Parent" : "213"},
	{"ID" : "217", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2_fu_178.mac_muladd_11ns_10ns_11ns_20_4_1_U366", "Parent" : "213"},
	{"ID" : "218", "Level" : "3", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.grp_upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2_fu_178.flow_control_loop_pipe_sequential_init_U", "Parent" : "213"},
	{"ID" : "219", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.mul_11ns_10ns_20_1_1_U375", "Parent" : "183"},
	{"ID" : "220", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_upsample_and_enhance_fu_402.mul_11ns_10ns_21_1_1_U376", "Parent" : "183"},
	{"ID" : "221", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.control_s_axi_U", "Parent" : "0"},
	{"ID" : "222", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.gmem0_m_axi_U", "Parent" : "0"},
	{"ID" : "223", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.gmem1_m_axi_U", "Parent" : "0"},
	{"ID" : "224", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.gmem2_m_axi_U", "Parent" : "0"},
	{"ID" : "225", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.mul_10ns_12ns_21_1_1_U390", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	zero_dce_accel {
		gmem0 {Type IO LastRead 12 FirstWrite -1}
		gmem1 {Type IO LastRead 62 FirstWrite -1}
		gmem2 {Type IO LastRead 20 FirstWrite -1}
		in_img {Type I LastRead 0 FirstWrite -1}
		out_img {Type I LastRead 0 FirstWrite -1}
		lowres_ddr {Type I LastRead 0 FirstWrite -1}
		x1_store_ddr {Type I LastRead 0 FirstWrite -1}
		x2_store_ddr {Type I LastRead 0 FirstWrite -1}
		x3_store_ddr {Type I LastRead 0 FirstWrite -1}
		x4_store_ddr {Type I LastRead 0 FirstWrite -1}
		x5_store_ddr {Type I LastRead 0 FirstWrite -1}
		x6_store_ddr {Type I LastRead 0 FirstWrite -1}
		curve_buf_low_ddr {Type I LastRead 0 FirstWrite -1}
		curve_buf_high_ddr {Type I LastRead 0 FirstWrite -1}
		img_buf_ddr {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		e_conv1_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv1_depth_w {Type I LastRead -1 FirstWrite -1}
		line_buf {Type IO LastRead -1 FirstWrite -1}
		e_conv1_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv1_point_w {Type I LastRead -1 FirstWrite -1}
		e_conv2_depth_w {Type I LastRead -1 FirstWrite -1}
		e_conv2_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv2_point_w {Type I LastRead -1 FirstWrite -1}
		e_conv2_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv3_depth_w {Type I LastRead -1 FirstWrite -1}
		e_conv3_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv3_point_w {Type I LastRead -1 FirstWrite -1}
		e_conv3_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv4_depth_w {Type I LastRead -1 FirstWrite -1}
		e_conv4_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv4_point_w {Type I LastRead -1 FirstWrite -1}
		e_conv4_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv5_depth_w {Type I LastRead -1 FirstWrite -1}
		e_conv5_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv5_point_w {Type I LastRead -1 FirstWrite -1}
		e_conv5_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv6_depth_w {Type I LastRead -1 FirstWrite -1}
		e_conv6_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv6_point_w {Type I LastRead -1 FirstWrite -1}
		e_conv6_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv7_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv7_depth_w {Type I LastRead -1 FirstWrite -1}
		e_conv7_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv7_point_w {Type I LastRead -1 FirstWrite -1}
		tanh_table {Type I LastRead -1 FirstWrite -1}
		rgb_gain {Type I LastRead -1 FirstWrite -1}}
	downsample_to_ddr {
		gmem0 {Type I LastRead 12 FirstWrite -1}
		in_img {Type I LastRead 0 FirstWrite -1}
		gmem1 {Type O LastRead 4 FirstWrite 15}
		lowres_ddr {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		out_height_read {Type I LastRead 0 FirstWrite -1}
		out_width_read {Type I LastRead 0 FirstWrite -1}}
	downsample_12x {
		gmem0 {Type I LastRead 12 FirstWrite -1}
		in_img {Type I LastRead 0 FirstWrite -1}
		gmem1 {Type O LastRead 4 FirstWrite 15}
		lowres_ddr {Type I LastRead 0 FirstWrite -1}
		out_height_read {Type I LastRead 0 FirstWrite -1}
		out_width_read {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}}
	downsample_12x_Pipeline_VITIS_LOOP_190_3 {
		r_3 {Type I LastRead 0 FirstWrite -1}
		g_3 {Type I LastRead 0 FirstWrite -1}
		zext_ln186_2 {Type I LastRead 0 FirstWrite -1}
		w0_out {Type O LastRead -1 FirstWrite 1}}
	run_layer_ddr_to_ddr_3_16_s {
		gmem1 {Type IO LastRead 4 FirstWrite -1}
		in_ddr {Type I LastRead 1 FirstWrite -1}
		out_ddr {Type I LastRead 5 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		e_conv1_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv1_depth_w {Type I LastRead -1 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}
		e_conv1_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv1_point_w {Type I LastRead -1 FirstWrite -1}}
	read_mem_to_stream {
		gmem1 {Type I LastRead 2 FirstWrite -1}
		in_ddr {Type I LastRead 1 FirstWrite -1}
		s_main {Type O LastRead -1 FirstWrite 3}
		npix {Type I LastRead 0 FirstWrite -1}}
	read_mem_to_stream_Pipeline_VITIS_LOOP_835_1 {
		npix {Type I LastRead 0 FirstWrite -1}
		gmem1 {Type I LastRead 2 FirstWrite -1}
		sext_ln835 {Type I LastRead 0 FirstWrite -1}
		s_main {Type O LastRead -1 FirstWrite 3}}
	fused_conv_block_5 {
		s_in {Type I LastRead 2 FirstWrite -1}
		s_out {Type O LastRead -1 FirstWrite 1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		e_conv1_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv1_depth_w {Type I LastRead -1 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}
		e_conv1_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv1_point_w {Type I LastRead -1 FirstWrite -1}}
	depthwise_3x3_stream_6 {
		s_in {Type I LastRead 2 FirstWrite -1}
		temp_stream {Type O LastRead -1 FirstWrite 26}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}
		height_c {Type O LastRead -1 FirstWrite 0}
		width_c {Type O LastRead -1 FirstWrite 0}
		e_conv1_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv1_depth_w {Type I LastRead -1 FirstWrite -1}}
	pointwise_1x1_stream_7 {
		temp_stream {Type I LastRead 1 FirstWrite -1}
		temp_stream2 {Type O LastRead -1 FirstWrite 20}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		e_conv1_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv1_point_w {Type I LastRead -1 FirstWrite -1}}
	pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_515_2 {
		local_out {Type O LastRead -1 FirstWrite 1}
		e_conv1_point_b {Type I LastRead -1 FirstWrite -1}}
	pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_540_5 {
		local_out {Type I LastRead 0 FirstWrite -1}
		o {Type O LastRead -1 FirstWrite 1}}
	fused_conv_block_Block_entry_proc_6 {
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}}
	fused_conv_block_Loop_VITIS_LOOP_685_1_proc_3 {
		p_read {Type I LastRead 0 FirstWrite -1}
		temp_stream2 {Type I LastRead 1 FirstWrite -1}
		s_out {Type O LastRead -1 FirstWrite 1}}
	write_stream_to_mem {
		s_out {Type I LastRead 1 FirstWrite -1}
		gmem1 {Type O LastRead 4 FirstWrite 2}
		out_ddr {Type I LastRead 1 FirstWrite -1}
		npix {Type I LastRead 0 FirstWrite -1}}
	write_stream_to_mem_Pipeline_VITIS_LOOP_856_1 {
		npix {Type I LastRead 0 FirstWrite -1}
		gmem1 {Type O LastRead -1 FirstWrite 2}
		sext_ln856 {Type I LastRead 0 FirstWrite -1}
		s_out {Type I LastRead 1 FirstWrite -1}}
	run_layer_ddr_to_ddr_16_16_s {
		gmem1 {Type IO LastRead 4 FirstWrite -1}
		in_ddr {Type I LastRead 1 FirstWrite -1}
		out_ddr {Type I LastRead 5 FirstWrite -1}
		dw_w {Type I LastRead 22 FirstWrite -1}
		dw_b {Type I LastRead 18 FirstWrite -1}
		pw_w {Type I LastRead 9 FirstWrite -1}
		pw_b {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}}
	read_mem_to_stream {
		gmem1 {Type I LastRead 2 FirstWrite -1}
		in_ddr {Type I LastRead 1 FirstWrite -1}
		s_main {Type O LastRead -1 FirstWrite 3}
		npix {Type I LastRead 0 FirstWrite -1}}
	read_mem_to_stream_Pipeline_VITIS_LOOP_835_1 {
		npix {Type I LastRead 0 FirstWrite -1}
		gmem1 {Type I LastRead 2 FirstWrite -1}
		sext_ln835 {Type I LastRead 0 FirstWrite -1}
		s_main {Type O LastRead -1 FirstWrite 3}}
	fused_conv_block_3 {
		s_in {Type I LastRead 2 FirstWrite -1}
		s_out {Type O LastRead -1 FirstWrite 1}
		dw_weights {Type I LastRead 22 FirstWrite -1}
		dw_bias {Type I LastRead 18 FirstWrite -1}
		pw_weights {Type I LastRead 9 FirstWrite -1}
		pw_bias {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}}
	depthwise_3x3_stream {
		s_in {Type I LastRead 2 FirstWrite -1}
		temp_stream {Type O LastRead -1 FirstWrite 26}
		weights {Type I LastRead 22 FirstWrite -1}
		bias {Type I LastRead 18 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}}
	pointwise_1x1_stream_4 {
		temp_stream {Type I LastRead 1 FirstWrite -1}
		temp_stream2 {Type O LastRead -1 FirstWrite 20}
		weights {Type I LastRead 9 FirstWrite -1}
		bias {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}}
	pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_515_2 {
		bias {Type I LastRead 0 FirstWrite -1}
		local_out {Type O LastRead -1 FirstWrite 1}}
	pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_540_5 {
		local_out {Type I LastRead 0 FirstWrite -1}
		o {Type O LastRead -1 FirstWrite 1}}
	fused_conv_block_Block_entry_proc_5 {
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}}
	fused_conv_block_Loop_VITIS_LOOP_685_1_proc_2 {
		p_read {Type I LastRead 0 FirstWrite -1}
		temp_stream2 {Type I LastRead 1 FirstWrite -1}
		s_out {Type O LastRead -1 FirstWrite 1}}
	write_stream_to_mem {
		s_out {Type I LastRead 1 FirstWrite -1}
		gmem1 {Type O LastRead 4 FirstWrite 2}
		out_ddr {Type I LastRead 1 FirstWrite -1}
		npix {Type I LastRead 0 FirstWrite -1}}
	write_stream_to_mem_Pipeline_VITIS_LOOP_856_1 {
		npix {Type I LastRead 0 FirstWrite -1}
		gmem1 {Type O LastRead -1 FirstWrite 2}
		sext_ln856 {Type I LastRead 0 FirstWrite -1}
		s_out {Type I LastRead 1 FirstWrite -1}}
	run_concat_layer_ddr_16_16_s {
		gmem1 {Type IO LastRead 4 FirstWrite -1}
		main_ddr {Type I LastRead 1 FirstWrite -1}
		skip_ddr {Type I LastRead 3 FirstWrite -1}
		out_ddr {Type I LastRead 9 FirstWrite -1}
		dw_w {Type I LastRead 22 FirstWrite -1}
		dw_b {Type I LastRead 18 FirstWrite -1}
		pw_w {Type I LastRead 9 FirstWrite -1}
		pw_b {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}}
	read_mem_to_stream {
		gmem1 {Type I LastRead 2 FirstWrite -1}
		in_ddr {Type I LastRead 1 FirstWrite -1}
		s_main {Type O LastRead -1 FirstWrite 3}
		npix {Type I LastRead 0 FirstWrite -1}}
	read_mem_to_stream_Pipeline_VITIS_LOOP_835_1 {
		npix {Type I LastRead 0 FirstWrite -1}
		gmem1 {Type I LastRead 2 FirstWrite -1}
		sext_ln835 {Type I LastRead 0 FirstWrite -1}
		s_main {Type O LastRead -1 FirstWrite 3}}
	concat_op {
		s_main {Type I LastRead 1 FirstWrite -1}
		s_skip {Type I LastRead 1 FirstWrite -1}
		s_sum {Type O LastRead -1 FirstWrite 1}
		n {Type I LastRead 0 FirstWrite -1}}
	fused_conv_block_1 {
		s_sum {Type I LastRead 2 FirstWrite -1}
		s_out {Type O LastRead -1 FirstWrite 1}
		dw_weights {Type I LastRead 22 FirstWrite -1}
		dw_bias {Type I LastRead 18 FirstWrite -1}
		pw_weights {Type I LastRead 9 FirstWrite -1}
		pw_bias {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}}
	depthwise_3x3_stream_86 {
		s_sum {Type I LastRead 2 FirstWrite -1}
		temp_stream {Type O LastRead -1 FirstWrite 26}
		weights {Type I LastRead 22 FirstWrite -1}
		bias {Type I LastRead 18 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}}
	pointwise_1x1_stream_2 {
		temp_stream {Type I LastRead 1 FirstWrite -1}
		temp_stream2 {Type O LastRead -1 FirstWrite 20}
		weights {Type I LastRead 9 FirstWrite -1}
		bias {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}}
	pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_515_2 {
		bias {Type I LastRead 0 FirstWrite -1}
		local_out {Type O LastRead -1 FirstWrite 1}}
	pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_540_5 {
		local_out {Type I LastRead 0 FirstWrite -1}
		o {Type O LastRead -1 FirstWrite 1}}
	fused_conv_block_Block_entry_proc_4 {
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}}
	fused_conv_block_Loop_VITIS_LOOP_685_1_proc_1 {
		p_read {Type I LastRead 0 FirstWrite -1}
		temp_stream2 {Type I LastRead 1 FirstWrite -1}
		s_out {Type O LastRead -1 FirstWrite 1}}
	write_stream_to_mem {
		s_out {Type I LastRead 1 FirstWrite -1}
		gmem1 {Type O LastRead 4 FirstWrite 2}
		out_ddr {Type I LastRead 1 FirstWrite -1}
		npix {Type I LastRead 0 FirstWrite -1}}
	write_stream_to_mem_Pipeline_VITIS_LOOP_856_1 {
		npix {Type I LastRead 0 FirstWrite -1}
		gmem1 {Type O LastRead -1 FirstWrite 2}
		sext_ln856 {Type I LastRead 0 FirstWrite -1}
		s_out {Type I LastRead 1 FirstWrite -1}}
	run_curve_layer_ddr_16_3_s {
		gmem1 {Type IO LastRead 7 FirstWrite -1}
		main_ddr {Type I LastRead 1 FirstWrite -1}
		skip_ddr {Type I LastRead 3 FirstWrite -1}
		out_ddr {Type I LastRead 9 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		e_conv7_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv7_depth_w {Type I LastRead -1 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}
		e_conv7_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv7_point_w {Type I LastRead -1 FirstWrite -1}
		tanh_table {Type I LastRead -1 FirstWrite -1}
		rgb_gain {Type I LastRead -1 FirstWrite -1}}
	read_mem_to_stream {
		gmem1 {Type I LastRead 2 FirstWrite -1}
		in_ddr {Type I LastRead 1 FirstWrite -1}
		s_main {Type O LastRead -1 FirstWrite 3}
		npix {Type I LastRead 0 FirstWrite -1}}
	read_mem_to_stream_Pipeline_VITIS_LOOP_835_1 {
		npix {Type I LastRead 0 FirstWrite -1}
		gmem1 {Type I LastRead 2 FirstWrite -1}
		sext_ln835 {Type I LastRead 0 FirstWrite -1}
		s_main {Type O LastRead -1 FirstWrite 3}}
	concat_op {
		s_main {Type I LastRead 1 FirstWrite -1}
		s_skip {Type I LastRead 1 FirstWrite -1}
		s_sum {Type O LastRead -1 FirstWrite 1}
		n {Type I LastRead 0 FirstWrite -1}}
	fused_conv_block {
		s_sum {Type I LastRead 2 FirstWrite -1}
		s_curve_pw {Type O LastRead -1 FirstWrite 1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		e_conv7_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv7_depth_w {Type I LastRead -1 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}
		e_conv7_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv7_point_w {Type I LastRead -1 FirstWrite -1}}
	depthwise_3x3_stream_8 {
		s_sum {Type I LastRead 2 FirstWrite -1}
		temp_stream {Type O LastRead -1 FirstWrite 26}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		line_buf {Type IO LastRead 22 FirstWrite 2}
		height_c {Type O LastRead -1 FirstWrite 0}
		width_c {Type O LastRead -1 FirstWrite 0}
		e_conv7_depth_b {Type I LastRead -1 FirstWrite -1}
		e_conv7_depth_w {Type I LastRead -1 FirstWrite -1}}
	pointwise_1x1_stream {
		temp_stream {Type I LastRead 1 FirstWrite -1}
		temp_stream2 {Type O LastRead -1 FirstWrite 20}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}
		e_conv7_point_b {Type I LastRead -1 FirstWrite -1}
		e_conv7_point_w {Type I LastRead -1 FirstWrite -1}}
	pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2 {
		local_out {Type O LastRead -1 FirstWrite 1}
		e_conv7_point_b {Type I LastRead -1 FirstWrite -1}}
	pointwise_1x1_stream_Pipeline_VITIS_LOOP_540_5 {
		local_out {Type I LastRead 0 FirstWrite -1}
		o {Type O LastRead -1 FirstWrite 1}}
	fused_conv_block_Block_entry_proc {
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}}
	fused_conv_block_Loop_VITIS_LOOP_685_1_proc {
		p_read {Type I LastRead 0 FirstWrite -1}
		temp_stream2 {Type I LastRead 1 FirstWrite -1}
		s_curve_pw {Type O LastRead -1 FirstWrite 1}}
	curve_to_buf {
		s_curve_pw {Type I LastRead 1 FirstWrite -1}
		gmem1 {Type O LastRead 7 FirstWrite 6}
		curve_buf {Type I LastRead 0 FirstWrite -1}
		npix {Type I LastRead 0 FirstWrite -1}
		tanh_table {Type I LastRead -1 FirstWrite -1}
		rgb_gain {Type I LastRead -1 FirstWrite -1}}
	curve_to_buf_Pipeline_VITIS_LOOP_735_3 {
		zext_ln735 {Type I LastRead 0 FirstWrite -1}
		local_buf {Type O LastRead -1 FirstWrite 6}
		s_curve_pw {Type I LastRead 1 FirstWrite -1}
		tanh_table {Type I LastRead -1 FirstWrite -1}
		rgb_gain {Type I LastRead -1 FirstWrite -1}}
	upsample_and_enhance {
		gmem1 {Type I LastRead 62 FirstWrite -1}
		curve_low {Type I LastRead 0 FirstWrite -1}
		gmem2 {Type IO LastRead 20 FirstWrite -1}
		curve_high {Type I LastRead 0 FirstWrite -1}
		img_buf {Type I LastRead 2 FirstWrite -1}
		gmem0 {Type IO LastRead 9 FirstWrite -1}
		in_img {Type I LastRead 2 FirstWrite -1}
		out_img {Type I LastRead 6 FirstWrite -1}
		low_h {Type I LastRead 0 FirstWrite -1}
		low_w {Type I LastRead 0 FirstWrite -1}
		high_h {Type I LastRead 0 FirstWrite -1}
		high_w {Type I LastRead 0 FirstWrite -1}}
	upsample_curves {
		gmem1 {Type I LastRead 62 FirstWrite -1}
		curve_buf_low {Type I LastRead 35 FirstWrite -1}
		gmem2 {Type IO LastRead 20 FirstWrite 17}
		curve_buf_high {Type I LastRead 35 FirstWrite -1}
		low_h {Type I LastRead 0 FirstWrite -1}
		low_w {Type I LastRead 0 FirstWrite -1}
		high_h {Type I LastRead 0 FirstWrite -1}
		high_w {Type I LastRead 0 FirstWrite -1}}
	upsample_curves_Pipeline_VITIS_LOOP_249_4 {
		high_w {Type I LastRead 0 FirstWrite -1}
		scale_w {Type I LastRead 0 FirstWrite -1}
		low_w_cast {Type I LastRead 0 FirstWrite -1}
		empty {Type I LastRead 0 FirstWrite -1}
		phi_mul {Type I LastRead 0 FirstWrite -1}
		line_buf_1_1 {Type I LastRead 15 FirstWrite -1}
		curve_buf_high {Type I LastRead 0 FirstWrite -1}
		gmem2 {Type IO LastRead 20 FirstWrite 17}
		line_buf_1 {Type I LastRead 15 FirstWrite -1}
		line_buf_2 {Type I LastRead 15 FirstWrite -1}}
	input_to_img_buf {
		gmem0 {Type I LastRead 1 FirstWrite -1}
		in_img {Type I LastRead 0 FirstWrite -1}
		gmem2 {Type O LastRead 14 FirstWrite 3}
		img_buf {Type I LastRead 8 FirstWrite -1}
		npix {Type I LastRead 0 FirstWrite -1}}
	input_to_img_buf_Pipeline_VITIS_LOOP_765_1 {
		npix {Type I LastRead 0 FirstWrite -1}
		gmem0 {Type I LastRead 1 FirstWrite -1}
		sext_ln765 {Type I LastRead 0 FirstWrite -1}
		img_buf {Type I LastRead 0 FirstWrite -1}
		gmem2 {Type O LastRead 6 FirstWrite 3}
		p_0_025893_out {Type O LastRead -1 FirstWrite 7}
		p_0_026082_out {Type O LastRead -1 FirstWrite 7}
		p_0_026271_out {Type O LastRead -1 FirstWrite 7}
		p_0_026460_out {Type O LastRead -1 FirstWrite 7}
		p_0_026649_out {Type O LastRead -1 FirstWrite 7}
		p_0_026838_out {Type O LastRead -1 FirstWrite 7}
		p_0_027027_out {Type O LastRead -1 FirstWrite 7}
		p_0_027216_out {Type O LastRead -1 FirstWrite 7}
		k_2_out {Type O LastRead -1 FirstWrite 7}
		word_idx_out {Type O LastRead -1 FirstWrite 7}
		zext_ln765_out {Type O LastRead -1 FirstWrite 7}}
	input_to_img_buf_Pipeline_VITIS_LOOP_788_3 {
		p_0_025893_reload {Type I LastRead 0 FirstWrite -1}
		p_0_026082_reload {Type I LastRead 0 FirstWrite -1}
		p_0_026271_reload {Type I LastRead 0 FirstWrite -1}
		p_0_026460_reload {Type I LastRead 0 FirstWrite -1}
		p_0_026649_reload {Type I LastRead 0 FirstWrite -1}
		p_0_026838_reload {Type I LastRead 0 FirstWrite -1}
		p_0_027027_reload {Type I LastRead 0 FirstWrite -1}
		zext_ln765_reload {Type I LastRead 0 FirstWrite -1}
		p_0_025885_out {Type O LastRead -1 FirstWrite 0}
		p_0_026074_out {Type O LastRead -1 FirstWrite 0}
		p_0_026263_out {Type O LastRead -1 FirstWrite 0}
		p_0_026452_out {Type O LastRead -1 FirstWrite 0}
		p_0_026641_out {Type O LastRead -1 FirstWrite 0}
		p_0_026830_out {Type O LastRead -1 FirstWrite 0}
		p_0_027019_out {Type O LastRead -1 FirstWrite 0}}
	enhance_image {
		gmem2 {Type IO LastRead 15 FirstWrite 14}
		img_buf {Type I LastRead 0 FirstWrite -1}
		curve_buf {Type I LastRead 0 FirstWrite -1}
		height {Type I LastRead 0 FirstWrite -1}
		width {Type I LastRead 0 FirstWrite -1}}
	upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2 {
		mul_ln807 {Type I LastRead 0 FirstWrite -1}
		gmem0 {Type O LastRead -1 FirstWrite 17}
		sext_ln807 {Type I LastRead 0 FirstWrite -1}
		high_w {Type I LastRead 0 FirstWrite -1}
		zext_ln973_1 {Type I LastRead 0 FirstWrite -1}
		img_buf {Type I LastRead 0 FirstWrite -1}
		gmem2 {Type I LastRead 15 FirstWrite -1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "0", "Max" : "0"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	gmem0 { m_axi {  { m_axi_gmem0_AWVALID VALID 1 1 }  { m_axi_gmem0_AWREADY READY 0 1 }  { m_axi_gmem0_AWADDR ADDR 1 64 }  { m_axi_gmem0_AWID ID 1 1 }  { m_axi_gmem0_AWLEN SIZE 1 8 }  { m_axi_gmem0_AWSIZE BURST 1 3 }  { m_axi_gmem0_AWBURST LOCK 1 2 }  { m_axi_gmem0_AWLOCK CACHE 1 2 }  { m_axi_gmem0_AWCACHE PROT 1 4 }  { m_axi_gmem0_AWPROT QOS 1 3 }  { m_axi_gmem0_AWQOS REGION 1 4 }  { m_axi_gmem0_AWREGION USER 1 4 }  { m_axi_gmem0_AWUSER DATA 1 1 }  { m_axi_gmem0_WVALID VALID 1 1 }  { m_axi_gmem0_WREADY READY 0 1 }  { m_axi_gmem0_WDATA FIFONUM 1 32 }  { m_axi_gmem0_WSTRB STRB 1 4 }  { m_axi_gmem0_WLAST LAST 1 1 }  { m_axi_gmem0_WID ID 1 1 }  { m_axi_gmem0_WUSER DATA 1 1 }  { m_axi_gmem0_ARVALID VALID 1 1 }  { m_axi_gmem0_ARREADY READY 0 1 }  { m_axi_gmem0_ARADDR ADDR 1 64 }  { m_axi_gmem0_ARID ID 1 1 }  { m_axi_gmem0_ARLEN SIZE 1 8 }  { m_axi_gmem0_ARSIZE BURST 1 3 }  { m_axi_gmem0_ARBURST LOCK 1 2 }  { m_axi_gmem0_ARLOCK CACHE 1 2 }  { m_axi_gmem0_ARCACHE PROT 1 4 }  { m_axi_gmem0_ARPROT QOS 1 3 }  { m_axi_gmem0_ARQOS REGION 1 4 }  { m_axi_gmem0_ARREGION USER 1 4 }  { m_axi_gmem0_ARUSER DATA 1 1 }  { m_axi_gmem0_RVALID VALID 0 1 }  { m_axi_gmem0_RREADY READY 1 1 }  { m_axi_gmem0_RDATA FIFONUM 0 32 }  { m_axi_gmem0_RLAST LAST 0 1 }  { m_axi_gmem0_RID ID 0 1 }  { m_axi_gmem0_RUSER DATA 0 1 }  { m_axi_gmem0_RRESP RESP 0 2 }  { m_axi_gmem0_BVALID VALID 0 1 }  { m_axi_gmem0_BREADY READY 1 1 }  { m_axi_gmem0_BRESP RESP 0 2 }  { m_axi_gmem0_BID ID 0 1 }  { m_axi_gmem0_BUSER DATA 0 1 } } }
	gmem1 { m_axi {  { m_axi_gmem1_AWVALID VALID 1 1 }  { m_axi_gmem1_AWREADY READY 0 1 }  { m_axi_gmem1_AWADDR ADDR 1 64 }  { m_axi_gmem1_AWID ID 1 1 }  { m_axi_gmem1_AWLEN SIZE 1 8 }  { m_axi_gmem1_AWSIZE BURST 1 3 }  { m_axi_gmem1_AWBURST LOCK 1 2 }  { m_axi_gmem1_AWLOCK CACHE 1 2 }  { m_axi_gmem1_AWCACHE PROT 1 4 }  { m_axi_gmem1_AWPROT QOS 1 3 }  { m_axi_gmem1_AWQOS REGION 1 4 }  { m_axi_gmem1_AWREGION USER 1 4 }  { m_axi_gmem1_AWUSER DATA 1 1 }  { m_axi_gmem1_WVALID VALID 1 1 }  { m_axi_gmem1_WREADY READY 0 1 }  { m_axi_gmem1_WDATA FIFONUM 1 128 }  { m_axi_gmem1_WSTRB STRB 1 16 }  { m_axi_gmem1_WLAST LAST 1 1 }  { m_axi_gmem1_WID ID 1 1 }  { m_axi_gmem1_WUSER DATA 1 1 }  { m_axi_gmem1_ARVALID VALID 1 1 }  { m_axi_gmem1_ARREADY READY 0 1 }  { m_axi_gmem1_ARADDR ADDR 1 64 }  { m_axi_gmem1_ARID ID 1 1 }  { m_axi_gmem1_ARLEN SIZE 1 8 }  { m_axi_gmem1_ARSIZE BURST 1 3 }  { m_axi_gmem1_ARBURST LOCK 1 2 }  { m_axi_gmem1_ARLOCK CACHE 1 2 }  { m_axi_gmem1_ARCACHE PROT 1 4 }  { m_axi_gmem1_ARPROT QOS 1 3 }  { m_axi_gmem1_ARQOS REGION 1 4 }  { m_axi_gmem1_ARREGION USER 1 4 }  { m_axi_gmem1_ARUSER DATA 1 1 }  { m_axi_gmem1_RVALID VALID 0 1 }  { m_axi_gmem1_RREADY READY 1 1 }  { m_axi_gmem1_RDATA FIFONUM 0 128 }  { m_axi_gmem1_RLAST LAST 0 1 }  { m_axi_gmem1_RID ID 0 1 }  { m_axi_gmem1_RUSER DATA 0 1 }  { m_axi_gmem1_RRESP RESP 0 2 }  { m_axi_gmem1_BVALID VALID 0 1 }  { m_axi_gmem1_BREADY READY 1 1 }  { m_axi_gmem1_BRESP RESP 0 2 }  { m_axi_gmem1_BID ID 0 1 }  { m_axi_gmem1_BUSER DATA 0 1 } } }
	gmem2 { m_axi {  { m_axi_gmem2_AWVALID VALID 1 1 }  { m_axi_gmem2_AWREADY READY 0 1 }  { m_axi_gmem2_AWADDR ADDR 1 64 }  { m_axi_gmem2_AWID ID 1 1 }  { m_axi_gmem2_AWLEN SIZE 1 8 }  { m_axi_gmem2_AWSIZE BURST 1 3 }  { m_axi_gmem2_AWBURST LOCK 1 2 }  { m_axi_gmem2_AWLOCK CACHE 1 2 }  { m_axi_gmem2_AWCACHE PROT 1 4 }  { m_axi_gmem2_AWPROT QOS 1 3 }  { m_axi_gmem2_AWQOS REGION 1 4 }  { m_axi_gmem2_AWREGION USER 1 4 }  { m_axi_gmem2_AWUSER DATA 1 1 }  { m_axi_gmem2_WVALID VALID 1 1 }  { m_axi_gmem2_WREADY READY 0 1 }  { m_axi_gmem2_WDATA FIFONUM 1 128 }  { m_axi_gmem2_WSTRB STRB 1 16 }  { m_axi_gmem2_WLAST LAST 1 1 }  { m_axi_gmem2_WID ID 1 1 }  { m_axi_gmem2_WUSER DATA 1 1 }  { m_axi_gmem2_ARVALID VALID 1 1 }  { m_axi_gmem2_ARREADY READY 0 1 }  { m_axi_gmem2_ARADDR ADDR 1 64 }  { m_axi_gmem2_ARID ID 1 1 }  { m_axi_gmem2_ARLEN SIZE 1 8 }  { m_axi_gmem2_ARSIZE BURST 1 3 }  { m_axi_gmem2_ARBURST LOCK 1 2 }  { m_axi_gmem2_ARLOCK CACHE 1 2 }  { m_axi_gmem2_ARCACHE PROT 1 4 }  { m_axi_gmem2_ARPROT QOS 1 3 }  { m_axi_gmem2_ARQOS REGION 1 4 }  { m_axi_gmem2_ARREGION USER 1 4 }  { m_axi_gmem2_ARUSER DATA 1 1 }  { m_axi_gmem2_RVALID VALID 0 1 }  { m_axi_gmem2_RREADY READY 1 1 }  { m_axi_gmem2_RDATA FIFONUM 0 128 }  { m_axi_gmem2_RLAST LAST 0 1 }  { m_axi_gmem2_RID ID 0 1 }  { m_axi_gmem2_RUSER DATA 0 1 }  { m_axi_gmem2_RRESP RESP 0 2 }  { m_axi_gmem2_BVALID VALID 0 1 }  { m_axi_gmem2_BREADY READY 1 1 }  { m_axi_gmem2_BRESP RESP 0 2 }  { m_axi_gmem2_BID ID 0 1 }  { m_axi_gmem2_BUSER DATA 0 1 } } }
}

set maxi_interface_dict [dict create]
dict set maxi_interface_dict gmem0 { CHANNEL_NUM 0 BUNDLE gmem0 NUM_READ_OUTSTANDING 16 NUM_WRITE_OUTSTANDING 16 MAX_READ_BURST_LENGTH 16 MAX_WRITE_BURST_LENGTH 16 READ_WRITE_MODE READ_WRITE}
dict set maxi_interface_dict gmem1 { CHANNEL_NUM 0 BUNDLE gmem1 NUM_READ_OUTSTANDING 16 NUM_WRITE_OUTSTANDING 16 MAX_READ_BURST_LENGTH 16 MAX_WRITE_BURST_LENGTH 16 READ_WRITE_MODE READ_WRITE}
dict set maxi_interface_dict gmem2 { CHANNEL_NUM 0 BUNDLE gmem2 NUM_READ_OUTSTANDING 16 NUM_WRITE_OUTSTANDING 16 MAX_READ_BURST_LENGTH 16 MAX_WRITE_BURST_LENGTH 16 READ_WRITE_MODE READ_WRITE}

# RTL port scheduling information:
set fifoSchedulingInfoList { 
}

# RTL bus port read request latency information:
set busReadReqLatencyList { 
	{ gmem0 1 }
	{ gmem1 1 }
	{ gmem2 1 }
}

# RTL bus port write response latency information:
set busWriteResLatencyList { 
	{ gmem0 1 }
	{ gmem1 1 }
	{ gmem2 1 }
}

# RTL array port load latency information:
set memoryLoadLatencyList { 
}
