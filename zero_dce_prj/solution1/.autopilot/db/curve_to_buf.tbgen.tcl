set moduleName curve_to_buf
set isTopModule 0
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
set cdfgNum 73
set C_modelName {curve_to_buf}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ s_curve_pw int 256 regular {fifo 0 volatile }  }
	{ gmem2 int 128 regular {axi_master 1}  }
	{ out_ddr int 64 regular {fifo 0}  }
	{ mul_loc int 32 regular {fifo 0}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "s_curve_pw", "interface" : "fifo", "bitwidth" : 256, "direction" : "READONLY"} , 
 	{ "Name" : "gmem2", "interface" : "axi_master", "bitwidth" : 128, "direction" : "WRITEONLY", "bitSlice":[ {"cElement": [{"cName": "curve_buf_low_ddr","offset": { "type": "dynamic","port_name": "curve_buf_low_ddr","bundle": "control"},"direction": "READWRITE"},{"cName": "curve_buf_high_ddr","offset": { "type": "dynamic","port_name": "curve_buf_high_ddr","bundle": "control"},"direction": "READWRITE"},{"cName": "img_buf_ddr","offset": { "type": "dynamic","port_name": "img_buf_ddr","bundle": "control"},"direction": "READWRITE"}]}]} , 
 	{ "Name" : "out_ddr", "interface" : "fifo", "bitwidth" : 64, "direction" : "READONLY"} , 
 	{ "Name" : "mul_loc", "interface" : "fifo", "bitwidth" : 32, "direction" : "READONLY"} ]}
# RTL Port declarations: 
set portNum 68
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_continue sc_in sc_logic 1 continue -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ s_curve_pw_dout sc_in sc_lv 256 signal 0 } 
	{ s_curve_pw_empty_n sc_in sc_logic 1 signal 0 } 
	{ s_curve_pw_read sc_out sc_logic 1 signal 0 } 
	{ s_curve_pw_num_data_valid sc_in sc_lv 5 signal 0 } 
	{ s_curve_pw_fifo_cap sc_in sc_lv 5 signal 0 } 
	{ m_axi_gmem2_0_AWVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_AWREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_AWADDR sc_out sc_lv 64 signal 1 } 
	{ m_axi_gmem2_0_AWID sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem2_0_AWLEN sc_out sc_lv 32 signal 1 } 
	{ m_axi_gmem2_0_AWSIZE sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem2_0_AWBURST sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem2_0_AWLOCK sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem2_0_AWCACHE sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem2_0_AWPROT sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem2_0_AWQOS sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem2_0_AWREGION sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem2_0_AWUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem2_0_WVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_WREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_WDATA sc_out sc_lv 128 signal 1 } 
	{ m_axi_gmem2_0_WSTRB sc_out sc_lv 16 signal 1 } 
	{ m_axi_gmem2_0_WLAST sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_WID sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem2_0_WUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem2_0_ARVALID sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_ARREADY sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_ARADDR sc_out sc_lv 64 signal 1 } 
	{ m_axi_gmem2_0_ARID sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem2_0_ARLEN sc_out sc_lv 32 signal 1 } 
	{ m_axi_gmem2_0_ARSIZE sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem2_0_ARBURST sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem2_0_ARLOCK sc_out sc_lv 2 signal 1 } 
	{ m_axi_gmem2_0_ARCACHE sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem2_0_ARPROT sc_out sc_lv 3 signal 1 } 
	{ m_axi_gmem2_0_ARQOS sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem2_0_ARREGION sc_out sc_lv 4 signal 1 } 
	{ m_axi_gmem2_0_ARUSER sc_out sc_lv 1 signal 1 } 
	{ m_axi_gmem2_0_RVALID sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_RREADY sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_RDATA sc_in sc_lv 128 signal 1 } 
	{ m_axi_gmem2_0_RLAST sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_RID sc_in sc_lv 1 signal 1 } 
	{ m_axi_gmem2_0_RFIFONUM sc_in sc_lv 9 signal 1 } 
	{ m_axi_gmem2_0_RUSER sc_in sc_lv 1 signal 1 } 
	{ m_axi_gmem2_0_RRESP sc_in sc_lv 2 signal 1 } 
	{ m_axi_gmem2_0_BVALID sc_in sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_BREADY sc_out sc_logic 1 signal 1 } 
	{ m_axi_gmem2_0_BRESP sc_in sc_lv 2 signal 1 } 
	{ m_axi_gmem2_0_BID sc_in sc_lv 1 signal 1 } 
	{ m_axi_gmem2_0_BUSER sc_in sc_lv 1 signal 1 } 
	{ out_ddr_dout sc_in sc_lv 64 signal 2 } 
	{ out_ddr_empty_n sc_in sc_logic 1 signal 2 } 
	{ out_ddr_read sc_out sc_logic 1 signal 2 } 
	{ out_ddr_num_data_valid sc_in sc_lv 4 signal 2 } 
	{ out_ddr_fifo_cap sc_in sc_lv 4 signal 2 } 
	{ mul_loc_dout sc_in sc_lv 32 signal 3 } 
	{ mul_loc_empty_n sc_in sc_logic 1 signal 3 } 
	{ mul_loc_read sc_out sc_logic 1 signal 3 } 
	{ mul_loc_num_data_valid sc_in sc_lv 3 signal 3 } 
	{ mul_loc_fifo_cap sc_in sc_lv 3 signal 3 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_continue", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "continue", "bundle":{"name": "ap_continue", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "s_curve_pw_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":256, "type": "signal", "bundle":{"name": "s_curve_pw", "role": "dout" }} , 
 	{ "name": "s_curve_pw_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "s_curve_pw", "role": "empty_n" }} , 
 	{ "name": "s_curve_pw_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "s_curve_pw", "role": "read" }} , 
 	{ "name": "s_curve_pw_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "s_curve_pw", "role": "num_data_valid" }} , 
 	{ "name": "s_curve_pw_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":5, "type": "signal", "bundle":{"name": "s_curve_pw", "role": "fifo_cap" }} , 
 	{ "name": "m_axi_gmem2_0_AWVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWVALID" }} , 
 	{ "name": "m_axi_gmem2_0_AWREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWREADY" }} , 
 	{ "name": "m_axi_gmem2_0_AWADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWADDR" }} , 
 	{ "name": "m_axi_gmem2_0_AWID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWID" }} , 
 	{ "name": "m_axi_gmem2_0_AWLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWLEN" }} , 
 	{ "name": "m_axi_gmem2_0_AWSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWSIZE" }} , 
 	{ "name": "m_axi_gmem2_0_AWBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWBURST" }} , 
 	{ "name": "m_axi_gmem2_0_AWLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWLOCK" }} , 
 	{ "name": "m_axi_gmem2_0_AWCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWCACHE" }} , 
 	{ "name": "m_axi_gmem2_0_AWPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWPROT" }} , 
 	{ "name": "m_axi_gmem2_0_AWQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWQOS" }} , 
 	{ "name": "m_axi_gmem2_0_AWREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWREGION" }} , 
 	{ "name": "m_axi_gmem2_0_AWUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_AWUSER" }} , 
 	{ "name": "m_axi_gmem2_0_WVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_WVALID" }} , 
 	{ "name": "m_axi_gmem2_0_WREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_WREADY" }} , 
 	{ "name": "m_axi_gmem2_0_WDATA", "direction": "out", "datatype": "sc_lv", "bitwidth":128, "type": "signal", "bundle":{"name": "gmem2", "role": "0_WDATA" }} , 
 	{ "name": "m_axi_gmem2_0_WSTRB", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "gmem2", "role": "0_WSTRB" }} , 
 	{ "name": "m_axi_gmem2_0_WLAST", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_WLAST" }} , 
 	{ "name": "m_axi_gmem2_0_WID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_WID" }} , 
 	{ "name": "m_axi_gmem2_0_WUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_WUSER" }} , 
 	{ "name": "m_axi_gmem2_0_ARVALID", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARVALID" }} , 
 	{ "name": "m_axi_gmem2_0_ARREADY", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARREADY" }} , 
 	{ "name": "m_axi_gmem2_0_ARADDR", "direction": "out", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARADDR" }} , 
 	{ "name": "m_axi_gmem2_0_ARID", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARID" }} , 
 	{ "name": "m_axi_gmem2_0_ARLEN", "direction": "out", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARLEN" }} , 
 	{ "name": "m_axi_gmem2_0_ARSIZE", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARSIZE" }} , 
 	{ "name": "m_axi_gmem2_0_ARBURST", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARBURST" }} , 
 	{ "name": "m_axi_gmem2_0_ARLOCK", "direction": "out", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARLOCK" }} , 
 	{ "name": "m_axi_gmem2_0_ARCACHE", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARCACHE" }} , 
 	{ "name": "m_axi_gmem2_0_ARPROT", "direction": "out", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARPROT" }} , 
 	{ "name": "m_axi_gmem2_0_ARQOS", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARQOS" }} , 
 	{ "name": "m_axi_gmem2_0_ARREGION", "direction": "out", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARREGION" }} , 
 	{ "name": "m_axi_gmem2_0_ARUSER", "direction": "out", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_ARUSER" }} , 
 	{ "name": "m_axi_gmem2_0_RVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_RVALID" }} , 
 	{ "name": "m_axi_gmem2_0_RREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_RREADY" }} , 
 	{ "name": "m_axi_gmem2_0_RDATA", "direction": "in", "datatype": "sc_lv", "bitwidth":128, "type": "signal", "bundle":{"name": "gmem2", "role": "0_RDATA" }} , 
 	{ "name": "m_axi_gmem2_0_RLAST", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_RLAST" }} , 
 	{ "name": "m_axi_gmem2_0_RID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_RID" }} , 
 	{ "name": "m_axi_gmem2_0_RFIFONUM", "direction": "in", "datatype": "sc_lv", "bitwidth":9, "type": "signal", "bundle":{"name": "gmem2", "role": "0_RFIFONUM" }} , 
 	{ "name": "m_axi_gmem2_0_RUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_RUSER" }} , 
 	{ "name": "m_axi_gmem2_0_RRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "0_RRESP" }} , 
 	{ "name": "m_axi_gmem2_0_BVALID", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_BVALID" }} , 
 	{ "name": "m_axi_gmem2_0_BREADY", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_BREADY" }} , 
 	{ "name": "m_axi_gmem2_0_BRESP", "direction": "in", "datatype": "sc_lv", "bitwidth":2, "type": "signal", "bundle":{"name": "gmem2", "role": "0_BRESP" }} , 
 	{ "name": "m_axi_gmem2_0_BID", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_BID" }} , 
 	{ "name": "m_axi_gmem2_0_BUSER", "direction": "in", "datatype": "sc_lv", "bitwidth":1, "type": "signal", "bundle":{"name": "gmem2", "role": "0_BUSER" }} , 
 	{ "name": "out_ddr_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":64, "type": "signal", "bundle":{"name": "out_ddr", "role": "dout" }} , 
 	{ "name": "out_ddr_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "out_ddr", "role": "empty_n" }} , 
 	{ "name": "out_ddr_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "out_ddr", "role": "read" }} , 
 	{ "name": "out_ddr_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "out_ddr", "role": "num_data_valid" }} , 
 	{ "name": "out_ddr_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":4, "type": "signal", "bundle":{"name": "out_ddr", "role": "fifo_cap" }} , 
 	{ "name": "mul_loc_dout", "direction": "in", "datatype": "sc_lv", "bitwidth":32, "type": "signal", "bundle":{"name": "mul_loc", "role": "dout" }} , 
 	{ "name": "mul_loc_empty_n", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mul_loc", "role": "empty_n" }} , 
 	{ "name": "mul_loc_read", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "signal", "bundle":{"name": "mul_loc", "role": "read" }} , 
 	{ "name": "mul_loc_num_data_valid", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "mul_loc", "role": "num_data_valid" }} , 
 	{ "name": "mul_loc_fifo_cap", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "mul_loc", "role": "fifo_cap" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1", "12"],
		"CDFG" : "curve_to_buf",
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
			{"Name" : "s_curve_pw", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0","-1"], "DependentChan" : "0", "DependentChanDepth" : "16", "DependentChanType" : "0",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138", "Port" : "s_curve_pw", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "gmem2", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem2_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_W", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_B", "Type" : "RtlSignal"}],
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138", "Port" : "gmem2", "Inst_start_state" : "2", "Inst_end_state" : "3"}]},
			{"Name" : "out_ddr", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "5", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "out_ddr_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "mul_loc", "Type" : "Fifo", "Direction" : "I", "DependentProc" : ["0"], "DependentChan" : "0", "DependentChanDepth" : "3", "DependentChanType" : "2",
				"BlockSignal" : [
					{"Name" : "mul_loc_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "tanh_table", "Type" : "Memory", "Direction" : "I",
				"SubConnect" : [
					{"ID" : "1", "SubInstance" : "grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138", "Port" : "tanh_table", "Inst_start_state" : "2", "Inst_end_state" : "3"}]}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138", "Parent" : "0", "Child" : ["2", "3", "4", "5", "6", "7", "8", "9", "10", "11"],
		"CDFG" : "curve_to_buf_Pipeline_VITIS_LOOP_746_1",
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
			{"Name" : "s_curve_pw", "Type" : "Fifo", "Direction" : "I",
				"BlockSignal" : [
					{"Name" : "s_curve_pw_blk_n", "Type" : "RtlSignal"}]},
			{"Name" : "curve_buf", "Type" : "None", "Direction" : "I"},
			{"Name" : "gmem2", "Type" : "MAXI", "Direction" : "O",
				"BlockSignal" : [
					{"Name" : "gmem2_blk_n_AW", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_W", "Type" : "RtlSignal"},
					{"Name" : "gmem2_blk_n_B", "Type" : "RtlSignal"}]},
			{"Name" : "pack_buf_6_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "pack_buf_5_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "pack_buf_4_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "pack_buf_3_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "pack_buf_2_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "pack_buf_1_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "pack_buf_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "pack_idx_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "word_idx_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "tanh_table", "Type" : "Memory", "Direction" : "I"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_746_1", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "3", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage1", "LastStateIter" : "ap_enable_reg_pp0_iter4", "LastStateBlock" : "ap_block_pp0_stage1_subdone", "QuitState" : "ap_ST_fsm_pp0_stage1", "QuitStateIter" : "ap_enable_reg_pp0_iter4", "QuitStateBlock" : "ap_block_pp0_stage1_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "2", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138.tanh_table_U", "Parent" : "1"},
	{"ID" : "3", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138.mul_16s_10s_26_1_1_U335", "Parent" : "1"},
	{"ID" : "4", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138.sparsemux_9_3_16_1_1_U336", "Parent" : "1"},
	{"ID" : "5", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138.mul_16s_10s_26_1_1_U337", "Parent" : "1"},
	{"ID" : "6", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138.sparsemux_9_3_16_1_1_U338", "Parent" : "1"},
	{"ID" : "7", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138.mul_16s_9ns_25_1_1_U339", "Parent" : "1"},
	{"ID" : "8", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138.mul_16s_10s_26_1_1_U340", "Parent" : "1"},
	{"ID" : "9", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138.sparsemux_9_3_16_1_1_U341", "Parent" : "1"},
	{"ID" : "10", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138.mul_16s_10ns_26_1_1_U342", "Parent" : "1"},
	{"ID" : "11", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138.flow_control_loop_pipe_sequential_init_U", "Parent" : "1"},
	{"ID" : "12", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_774_4_fu_159", "Parent" : "0", "Child" : ["13", "14", "15"],
		"CDFG" : "curve_to_buf_Pipeline_VITIS_LOOP_774_4",
		"Protocol" : "ap_ctrl_hs",
		"ControlExist" : "1", "ap_start" : "1", "ap_ready" : "1", "ap_done" : "1", "ap_continue" : "0", "ap_idle" : "1", "real_start" : "0",
		"Pipeline" : "None", "UnalignedPipeline" : "0", "RewindPipeline" : "0", "ProcessNetwork" : "0",
		"II" : "0",
		"VariableLatency" : "1", "ExactLatency" : "-1", "EstimateLatencyMin" : "2", "EstimateLatencyMax" : "9",
		"Combinational" : "0",
		"Datapath" : "0",
		"ClockEnable" : "0",
		"HasSubDataflow" : "0",
		"InDataflowNetwork" : "0",
		"HasNonBlockingOperation" : "0",
		"IsBlackBox" : "0",
		"Port" : [
			{"Name" : "pack_idx_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "pack_buf_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "pack_buf_1_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "pack_buf_2_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "pack_buf_3_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "pack_buf_4_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "pack_buf_5_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "pack_buf_6_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "w_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_774_4", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_pp0_stage0", "FirstStateIter" : "ap_enable_reg_pp0_iter0", "FirstStateBlock" : "ap_block_pp0_stage0_subdone", "LastState" : "ap_ST_fsm_pp0_stage0", "LastStateIter" : "ap_enable_reg_pp0_iter1", "LastStateBlock" : "ap_block_pp0_stage0_subdone", "QuitState" : "ap_ST_fsm_pp0_stage0", "QuitStateIter" : "ap_enable_reg_pp0_iter1", "QuitStateBlock" : "ap_block_pp0_stage0_subdone", "OneDepthLoop" : "0", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "13", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_774_4_fu_159.sparsemux_15_3_16_1_1_U361", "Parent" : "12"},
	{"ID" : "14", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_774_4_fu_159.partset_128ns_128ns_16ns_32ns_128_1_1_U362", "Parent" : "12"},
	{"ID" : "15", "Level" : "2", "Path" : "`AUTOTB_DUT_INST.grp_curve_to_buf_Pipeline_VITIS_LOOP_774_4_fu_159.flow_control_loop_pipe_sequential_init_U", "Parent" : "12"}]}


set ArgLastReadFirstWriteLatency {
	curve_to_buf {
		s_curve_pw {Type I LastRead 1 FirstWrite -1}
		gmem2 {Type O LastRead 10 FirstWrite 6}
		out_ddr {Type I LastRead 0 FirstWrite -1}
		mul_loc {Type I LastRead 0 FirstWrite -1}
		tanh_table {Type I LastRead -1 FirstWrite -1}}
	curve_to_buf_Pipeline_VITIS_LOOP_746_1 {
		npix {Type I LastRead 0 FirstWrite -1}
		s_curve_pw {Type I LastRead 1 FirstWrite -1}
		curve_buf {Type I LastRead 0 FirstWrite -1}
		gmem2 {Type O LastRead 9 FirstWrite 6}
		pack_buf_6_out {Type O LastRead -1 FirstWrite 10}
		pack_buf_5_out {Type O LastRead -1 FirstWrite 10}
		pack_buf_4_out {Type O LastRead -1 FirstWrite 10}
		pack_buf_3_out {Type O LastRead -1 FirstWrite 10}
		pack_buf_2_out {Type O LastRead -1 FirstWrite 10}
		pack_buf_1_out {Type O LastRead -1 FirstWrite 10}
		pack_buf_out {Type O LastRead -1 FirstWrite 10}
		pack_idx_out {Type O LastRead -1 FirstWrite 10}
		word_idx_out {Type O LastRead -1 FirstWrite 10}
		tanh_table {Type I LastRead -1 FirstWrite -1}}
	curve_to_buf_Pipeline_VITIS_LOOP_774_4 {
		pack_idx_reload {Type I LastRead 0 FirstWrite -1}
		pack_buf_reload {Type I LastRead 0 FirstWrite -1}
		pack_buf_1_reload {Type I LastRead 0 FirstWrite -1}
		pack_buf_2_reload {Type I LastRead 0 FirstWrite -1}
		pack_buf_3_reload {Type I LastRead 0 FirstWrite -1}
		pack_buf_4_reload {Type I LastRead 0 FirstWrite -1}
		pack_buf_5_reload {Type I LastRead 0 FirstWrite -1}
		pack_buf_6_reload {Type I LastRead 0 FirstWrite -1}
		w_out {Type O LastRead -1 FirstWrite 1}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	s_curve_pw { ap_fifo {  { s_curve_pw_dout fifo_data_in 0 256 }  { s_curve_pw_empty_n fifo_status 0 1 }  { s_curve_pw_read fifo_port_we 1 1 }  { s_curve_pw_num_data_valid fifo_status_num_data_valid 0 5 }  { s_curve_pw_fifo_cap fifo_update 0 5 } } }
	 { m_axi {  { m_axi_gmem2_0_AWVALID VALID 1 1 }  { m_axi_gmem2_0_AWREADY READY 0 1 }  { m_axi_gmem2_0_AWADDR ADDR 1 64 }  { m_axi_gmem2_0_AWID ID 1 1 }  { m_axi_gmem2_0_AWLEN SIZE 1 32 }  { m_axi_gmem2_0_AWSIZE BURST 1 3 }  { m_axi_gmem2_0_AWBURST LOCK 1 2 }  { m_axi_gmem2_0_AWLOCK CACHE 1 2 }  { m_axi_gmem2_0_AWCACHE PROT 1 4 }  { m_axi_gmem2_0_AWPROT QOS 1 3 }  { m_axi_gmem2_0_AWQOS REGION 1 4 }  { m_axi_gmem2_0_AWREGION USER 1 4 }  { m_axi_gmem2_0_AWUSER DATA 1 1 }  { m_axi_gmem2_0_WVALID VALID 1 1 }  { m_axi_gmem2_0_WREADY READY 0 1 }  { m_axi_gmem2_0_WDATA FIFONUM 1 128 }  { m_axi_gmem2_0_WSTRB STRB 1 16 }  { m_axi_gmem2_0_WLAST LAST 1 1 }  { m_axi_gmem2_0_WID ID 1 1 }  { m_axi_gmem2_0_WUSER DATA 1 1 }  { m_axi_gmem2_0_ARVALID VALID 1 1 }  { m_axi_gmem2_0_ARREADY READY 0 1 }  { m_axi_gmem2_0_ARADDR ADDR 1 64 }  { m_axi_gmem2_0_ARID ID 1 1 }  { m_axi_gmem2_0_ARLEN SIZE 1 32 }  { m_axi_gmem2_0_ARSIZE BURST 1 3 }  { m_axi_gmem2_0_ARBURST LOCK 1 2 }  { m_axi_gmem2_0_ARLOCK CACHE 1 2 }  { m_axi_gmem2_0_ARCACHE PROT 1 4 }  { m_axi_gmem2_0_ARPROT QOS 1 3 }  { m_axi_gmem2_0_ARQOS REGION 1 4 }  { m_axi_gmem2_0_ARREGION USER 1 4 }  { m_axi_gmem2_0_ARUSER DATA 1 1 }  { m_axi_gmem2_0_RVALID VALID 0 1 }  { m_axi_gmem2_0_RREADY READY 1 1 }  { m_axi_gmem2_0_RDATA FIFONUM 0 128 }  { m_axi_gmem2_0_RLAST LAST 0 1 }  { m_axi_gmem2_0_RID ID 0 1 }  { m_axi_gmem2_0_RFIFONUM LEN 0 9 }  { m_axi_gmem2_0_RUSER DATA 0 1 }  { m_axi_gmem2_0_RRESP RESP 0 2 }  { m_axi_gmem2_0_BVALID VALID 0 1 }  { m_axi_gmem2_0_BREADY READY 1 1 }  { m_axi_gmem2_0_BRESP RESP 0 2 }  { m_axi_gmem2_0_BID ID 0 1 }  { m_axi_gmem2_0_BUSER DATA 0 1 } } }
	out_ddr { ap_fifo {  { out_ddr_dout fifo_data_in 0 64 }  { out_ddr_empty_n fifo_status 0 1 }  { out_ddr_read fifo_port_we 1 1 }  { out_ddr_num_data_valid fifo_status_num_data_valid 0 4 }  { out_ddr_fifo_cap fifo_update 0 4 } } }
	mul_loc { ap_fifo {  { mul_loc_dout fifo_data_in 0 32 }  { mul_loc_empty_n fifo_status 0 1 }  { mul_loc_read fifo_port_we 1 1 }  { mul_loc_num_data_valid fifo_status_num_data_valid 0 3 }  { mul_loc_fifo_cap fifo_update 0 3 } } }
}
