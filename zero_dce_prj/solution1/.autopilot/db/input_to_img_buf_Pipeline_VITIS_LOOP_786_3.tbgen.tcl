set moduleName input_to_img_buf_Pipeline_VITIS_LOOP_786_3
set isTopModule 0
set isCombinational 0
set isDatapathOnly 0
set isPipelined 1
set pipeline_type loop_auto_rewind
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
set C_modelName {input_to_img_buf_Pipeline_VITIS_LOOP_786_3}
set C_modelType { void 0 }
set ap_memory_interface_dict [dict create]
set C_modelArgList {
	{ p_0_025893_reload int 16 regular  }
	{ p_0_026082_reload int 16 regular  }
	{ p_0_026271_reload int 16 regular  }
	{ p_0_026460_reload int 16 regular  }
	{ p_0_026649_reload int 16 regular  }
	{ p_0_026838_reload int 16 regular  }
	{ p_0_027027_reload int 16 regular  }
	{ zext_ln763_reload int 3 regular  }
	{ p_0_025885_out int 16 regular {pointer 1}  }
	{ p_0_026074_out int 16 regular {pointer 1}  }
	{ p_0_026263_out int 16 regular {pointer 1}  }
	{ p_0_026452_out int 16 regular {pointer 1}  }
	{ p_0_026641_out int 16 regular {pointer 1}  }
	{ p_0_026830_out int 16 regular {pointer 1}  }
	{ p_0_027019_out int 16 regular {pointer 1}  }
}
set hasAXIMCache 0
set l_AXIML2Cache [list]
set AXIMCacheInstDict [dict create]
set C_modelArgMapList {[ 
	{ "Name" : "p_0_025893_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "p_0_026082_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "p_0_026271_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "p_0_026460_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "p_0_026649_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "p_0_026838_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "p_0_027027_reload", "interface" : "wire", "bitwidth" : 16, "direction" : "READONLY"} , 
 	{ "Name" : "zext_ln763_reload", "interface" : "wire", "bitwidth" : 3, "direction" : "READONLY"} , 
 	{ "Name" : "p_0_025885_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_0_026074_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_0_026263_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_0_026452_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_0_026641_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_0_026830_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} , 
 	{ "Name" : "p_0_027019_out", "interface" : "wire", "bitwidth" : 16, "direction" : "WRITEONLY"} ]}
# RTL Port declarations: 
set portNum 28
set portList { 
	{ ap_clk sc_in sc_logic 1 clock -1 } 
	{ ap_rst sc_in sc_logic 1 reset -1 active_high_sync } 
	{ ap_start sc_in sc_logic 1 start -1 } 
	{ ap_done sc_out sc_logic 1 predone -1 } 
	{ ap_idle sc_out sc_logic 1 done -1 } 
	{ ap_ready sc_out sc_logic 1 ready -1 } 
	{ p_0_025893_reload sc_in sc_lv 16 signal 0 } 
	{ p_0_026082_reload sc_in sc_lv 16 signal 1 } 
	{ p_0_026271_reload sc_in sc_lv 16 signal 2 } 
	{ p_0_026460_reload sc_in sc_lv 16 signal 3 } 
	{ p_0_026649_reload sc_in sc_lv 16 signal 4 } 
	{ p_0_026838_reload sc_in sc_lv 16 signal 5 } 
	{ p_0_027027_reload sc_in sc_lv 16 signal 6 } 
	{ zext_ln763_reload sc_in sc_lv 3 signal 7 } 
	{ p_0_025885_out sc_out sc_lv 16 signal 8 } 
	{ p_0_025885_out_ap_vld sc_out sc_logic 1 outvld 8 } 
	{ p_0_026074_out sc_out sc_lv 16 signal 9 } 
	{ p_0_026074_out_ap_vld sc_out sc_logic 1 outvld 9 } 
	{ p_0_026263_out sc_out sc_lv 16 signal 10 } 
	{ p_0_026263_out_ap_vld sc_out sc_logic 1 outvld 10 } 
	{ p_0_026452_out sc_out sc_lv 16 signal 11 } 
	{ p_0_026452_out_ap_vld sc_out sc_logic 1 outvld 11 } 
	{ p_0_026641_out sc_out sc_lv 16 signal 12 } 
	{ p_0_026641_out_ap_vld sc_out sc_logic 1 outvld 12 } 
	{ p_0_026830_out sc_out sc_lv 16 signal 13 } 
	{ p_0_026830_out_ap_vld sc_out sc_logic 1 outvld 13 } 
	{ p_0_027019_out sc_out sc_lv 16 signal 14 } 
	{ p_0_027019_out_ap_vld sc_out sc_logic 1 outvld 14 } 
}
set NewPortList {[ 
	{ "name": "ap_clk", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "clock", "bundle":{"name": "ap_clk", "role": "default" }} , 
 	{ "name": "ap_rst", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "reset", "bundle":{"name": "ap_rst", "role": "default" }} , 
 	{ "name": "ap_start", "direction": "in", "datatype": "sc_logic", "bitwidth":1, "type": "start", "bundle":{"name": "ap_start", "role": "default" }} , 
 	{ "name": "ap_done", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "predone", "bundle":{"name": "ap_done", "role": "default" }} , 
 	{ "name": "ap_idle", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "done", "bundle":{"name": "ap_idle", "role": "default" }} , 
 	{ "name": "ap_ready", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "ready", "bundle":{"name": "ap_ready", "role": "default" }} , 
 	{ "name": "p_0_025893_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_025893_reload", "role": "default" }} , 
 	{ "name": "p_0_026082_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_026082_reload", "role": "default" }} , 
 	{ "name": "p_0_026271_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_026271_reload", "role": "default" }} , 
 	{ "name": "p_0_026460_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_026460_reload", "role": "default" }} , 
 	{ "name": "p_0_026649_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_026649_reload", "role": "default" }} , 
 	{ "name": "p_0_026838_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_026838_reload", "role": "default" }} , 
 	{ "name": "p_0_027027_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_027027_reload", "role": "default" }} , 
 	{ "name": "zext_ln763_reload", "direction": "in", "datatype": "sc_lv", "bitwidth":3, "type": "signal", "bundle":{"name": "zext_ln763_reload", "role": "default" }} , 
 	{ "name": "p_0_025885_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_025885_out", "role": "default" }} , 
 	{ "name": "p_0_025885_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_025885_out", "role": "ap_vld" }} , 
 	{ "name": "p_0_026074_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_026074_out", "role": "default" }} , 
 	{ "name": "p_0_026074_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_026074_out", "role": "ap_vld" }} , 
 	{ "name": "p_0_026263_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_026263_out", "role": "default" }} , 
 	{ "name": "p_0_026263_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_026263_out", "role": "ap_vld" }} , 
 	{ "name": "p_0_026452_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_026452_out", "role": "default" }} , 
 	{ "name": "p_0_026452_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_026452_out", "role": "ap_vld" }} , 
 	{ "name": "p_0_026641_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_026641_out", "role": "default" }} , 
 	{ "name": "p_0_026641_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_026641_out", "role": "ap_vld" }} , 
 	{ "name": "p_0_026830_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_026830_out", "role": "default" }} , 
 	{ "name": "p_0_026830_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_026830_out", "role": "ap_vld" }} , 
 	{ "name": "p_0_027019_out", "direction": "out", "datatype": "sc_lv", "bitwidth":16, "type": "signal", "bundle":{"name": "p_0_027019_out", "role": "default" }} , 
 	{ "name": "p_0_027019_out_ap_vld", "direction": "out", "datatype": "sc_logic", "bitwidth":1, "type": "outvld", "bundle":{"name": "p_0_027019_out", "role": "ap_vld" }}  ]}

set RtlHierarchyInfo {[
	{"ID" : "0", "Level" : "0", "Path" : "`AUTOTB_DUT_INST", "Parent" : "", "Child" : ["1"],
		"CDFG" : "input_to_img_buf_Pipeline_VITIS_LOOP_786_3",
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
			{"Name" : "zext_ln763_reload", "Type" : "None", "Direction" : "I"},
			{"Name" : "p_0_025885_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026074_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026263_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026452_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026641_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_026830_out", "Type" : "Vld", "Direction" : "O"},
			{"Name" : "p_0_027019_out", "Type" : "Vld", "Direction" : "O"}],
		"Loop" : [
			{"Name" : "VITIS_LOOP_786_3", "PipelineType" : "UPC",
				"LoopDec" : {"FSMBitwidth" : "1", "FirstState" : "ap_ST_fsm_state1", "FirstStateIter" : "", "FirstStateBlock" : "ap_ST_fsm_state1_blk", "LastState" : "ap_ST_fsm_state1", "LastStateIter" : "", "LastStateBlock" : "ap_ST_fsm_state1_blk", "QuitState" : "ap_ST_fsm_state1", "QuitStateIter" : "", "QuitStateBlock" : "ap_ST_fsm_state1_blk", "OneDepthLoop" : "1", "has_ap_ctrl" : "1", "has_continue" : "0"}}]},
	{"ID" : "1", "Level" : "1", "Path" : "`AUTOTB_DUT_INST.flow_control_loop_pipe_sequential_init_U", "Parent" : "0"}]}


set ArgLastReadFirstWriteLatency {
	input_to_img_buf_Pipeline_VITIS_LOOP_786_3 {
		p_0_025893_reload {Type I LastRead 0 FirstWrite -1}
		p_0_026082_reload {Type I LastRead 0 FirstWrite -1}
		p_0_026271_reload {Type I LastRead 0 FirstWrite -1}
		p_0_026460_reload {Type I LastRead 0 FirstWrite -1}
		p_0_026649_reload {Type I LastRead 0 FirstWrite -1}
		p_0_026838_reload {Type I LastRead 0 FirstWrite -1}
		p_0_027027_reload {Type I LastRead 0 FirstWrite -1}
		zext_ln763_reload {Type I LastRead 0 FirstWrite -1}
		p_0_025885_out {Type O LastRead -1 FirstWrite 0}
		p_0_026074_out {Type O LastRead -1 FirstWrite 0}
		p_0_026263_out {Type O LastRead -1 FirstWrite 0}
		p_0_026452_out {Type O LastRead -1 FirstWrite 0}
		p_0_026641_out {Type O LastRead -1 FirstWrite 0}
		p_0_026830_out {Type O LastRead -1 FirstWrite 0}
		p_0_027019_out {Type O LastRead -1 FirstWrite 0}}}

set hasDtUnsupportedChannel 0

set PerformanceInfo {[
	{"Name" : "Latency", "Min" : "-1", "Max" : "-1"}
	, {"Name" : "Interval", "Min" : "-1", "Max" : "-1"}
]}

set PipelineEnableSignalInfo {[
]}

set Spec2ImplPortList { 
	p_0_025893_reload { ap_none {  { p_0_025893_reload in_data 0 16 } } }
	p_0_026082_reload { ap_none {  { p_0_026082_reload in_data 0 16 } } }
	p_0_026271_reload { ap_none {  { p_0_026271_reload in_data 0 16 } } }
	p_0_026460_reload { ap_none {  { p_0_026460_reload in_data 0 16 } } }
	p_0_026649_reload { ap_none {  { p_0_026649_reload in_data 0 16 } } }
	p_0_026838_reload { ap_none {  { p_0_026838_reload in_data 0 16 } } }
	p_0_027027_reload { ap_none {  { p_0_027027_reload in_data 0 16 } } }
	zext_ln763_reload { ap_none {  { zext_ln763_reload in_data 0 3 } } }
	p_0_025885_out { ap_vld {  { p_0_025885_out out_data 1 16 }  { p_0_025885_out_ap_vld out_vld 1 1 } } }
	p_0_026074_out { ap_vld {  { p_0_026074_out out_data 1 16 }  { p_0_026074_out_ap_vld out_vld 1 1 } } }
	p_0_026263_out { ap_vld {  { p_0_026263_out out_data 1 16 }  { p_0_026263_out_ap_vld out_vld 1 1 } } }
	p_0_026452_out { ap_vld {  { p_0_026452_out out_data 1 16 }  { p_0_026452_out_ap_vld out_vld 1 1 } } }
	p_0_026641_out { ap_vld {  { p_0_026641_out out_data 1 16 }  { p_0_026641_out_ap_vld out_vld 1 1 } } }
	p_0_026830_out { ap_vld {  { p_0_026830_out out_data 1 16 }  { p_0_026830_out_ap_vld out_vld 1 1 } } }
	p_0_027019_out { ap_vld {  { p_0_027019_out out_data 1 16 }  { p_0_027019_out_ap_vld out_vld 1 1 } } }
}
