set ModuleHierarchy {[{
"Name" : "zero_dce_accel","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_downsample_to_ddr_fu_290","ID" : "1","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_downsample_12x_fu_86","ID" : "2","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_172_1","ID" : "3","Type" : "no",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_176_2","ID" : "4","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_downsample_12x_Pipeline_VITIS_LOOP_190_3_fu_284","ID" : "5","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_190_3","ID" : "6","Type" : "pipeline"},]},]},]},]},]},
	{"Name" : "grp_run_layer_ddr_to_ddr_3_16_s_fu_304","ID" : "7","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_read_mem_to_stream_fu_94","ID" : "8","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62","ID" : "9","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_835_1","ID" : "10","Type" : "pipeline"},]},]},
		{"Name" : "grp_fused_conv_block_5_fu_104","ID" : "11","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "depthwise_3x3_stream_6_U0","ID" : "12","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_414_1","ID" : "13","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_415_2","ID" : "14","Type" : "no",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_436_4","ID" : "15","Type" : "no",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_446_5","ID" : "16","Type" : "no",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_447_6","ID" : "17","Type" : "no"},]},]},]},]},]},
			{"Name" : "mul_loc_channel_U","ID" : "18","Type" : "sequential"},
			{"Name" : "pointwise_1x1_stream_7_U0","ID" : "19","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_500_1","ID" : "20","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_515_2_fu_594","ID" : "21","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_515_2","ID" : "22","Type" : "pipeline"},]},
				{"Name" : "grp_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_540_5_fu_601","ID" : "23","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_540_5","ID" : "24","Type" : "pipeline"},]},],
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_521_3_VITIS_LOOP_526_4","ID" : "25","Type" : "pipeline"},]},]},
			{"Name" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_3_U0","ID" : "26","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_685_1","ID" : "27","Type" : "pipeline"},]},]},
		{"Name" : "grp_write_stream_to_mem_fu_122","ID" : "28","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65","ID" : "29","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_856_1","ID" : "30","Type" : "pipeline"},]},]},]},
	{"Name" : "grp_run_layer_ddr_to_ddr_16_16_s_fu_324","ID" : "31","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_read_mem_to_stream_fu_94","ID" : "32","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62","ID" : "33","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_835_1","ID" : "34","Type" : "pipeline"},]},]},
		{"Name" : "grp_fused_conv_block_3_fu_104","ID" : "35","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "depthwise_3x3_stream_U0","ID" : "36","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_414_1","ID" : "37","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_415_2","ID" : "38","Type" : "no",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_436_4","ID" : "39","Type" : "no",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_446_5","ID" : "40","Type" : "no",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_447_6","ID" : "41","Type" : "no"},]},]},]},]},]},
			{"Name" : "pointwise_1x1_stream_4_U0","ID" : "42","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_500_1","ID" : "43","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_515_2_fu_584","ID" : "44","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_515_2","ID" : "45","Type" : "pipeline"},]},
				{"Name" : "grp_pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_540_5_fu_591","ID" : "46","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_540_5","ID" : "47","Type" : "pipeline"},]},],
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_521_3_VITIS_LOOP_526_4","ID" : "48","Type" : "pipeline"},]},]},
			{"Name" : "mul_loc_channel_U","ID" : "49","Type" : "sequential"},
			{"Name" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_2_U0","ID" : "50","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_685_1","ID" : "51","Type" : "pipeline"},]},]},
		{"Name" : "grp_write_stream_to_mem_fu_122","ID" : "52","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65","ID" : "53","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_856_1","ID" : "54","Type" : "pipeline"},]},]},]},
	{"Name" : "grp_run_concat_layer_ddr_16_16_s_fu_352","ID" : "55","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_read_mem_to_stream_fu_116","ID" : "56","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62","ID" : "57","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_835_1","ID" : "58","Type" : "pipeline"},]},]},
		{"Name" : "grp_concat_op_fu_127","ID" : "59","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_876_1","ID" : "60","Type" : "pipeline"},]},
		{"Name" : "grp_fused_conv_block_1_fu_135","ID" : "61","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "depthwise_3x3_stream_86_U0","ID" : "62","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_414_1","ID" : "63","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_415_2","ID" : "64","Type" : "no",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_436_4","ID" : "65","Type" : "no",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_446_5","ID" : "66","Type" : "no",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_447_6","ID" : "67","Type" : "no"},]},]},]},]},]},
			{"Name" : "pointwise_1x1_stream_2_U0","ID" : "68","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_500_1","ID" : "69","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_515_2_fu_584","ID" : "70","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_515_2","ID" : "71","Type" : "pipeline"},]},
				{"Name" : "grp_pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_540_5_fu_591","ID" : "72","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_540_5","ID" : "73","Type" : "pipeline"},]},],
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_521_3_VITIS_LOOP_526_4","ID" : "74","Type" : "pipeline"},]},]},
			{"Name" : "mul_loc_channel_U","ID" : "75","Type" : "sequential"},
			{"Name" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_1_U0","ID" : "76","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_685_1","ID" : "77","Type" : "pipeline"},]},]},
		{"Name" : "grp_write_stream_to_mem_fu_153","ID" : "78","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1_fu_65","ID" : "79","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_856_1","ID" : "80","Type" : "pipeline"},]},]},]},
	{"Name" : "grp_run_curve_layer_ddr_16_3_s_fu_377","ID" : "81","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_read_mem_to_stream_fu_120","ID" : "82","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1_fu_62","ID" : "83","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_835_1","ID" : "84","Type" : "pipeline"},]},]},
		{"Name" : "grp_concat_op_fu_131","ID" : "85","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_876_1","ID" : "86","Type" : "pipeline"},]},
		{"Name" : "grp_fused_conv_block_fu_139","ID" : "87","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "depthwise_3x3_stream_8_U0","ID" : "88","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_414_1","ID" : "89","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_415_2","ID" : "90","Type" : "no",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_436_4","ID" : "91","Type" : "no",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_446_5","ID" : "92","Type" : "no",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_447_6","ID" : "93","Type" : "no"},]},]},]},]},]},
			{"Name" : "mul_loc_channel_U","ID" : "94","Type" : "sequential"},
			{"Name" : "pointwise_1x1_stream_U0","ID" : "95","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_500_1","ID" : "96","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2_fu_598","ID" : "97","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_515_2","ID" : "98","Type" : "pipeline"},]},
				{"Name" : "grp_pointwise_1x1_stream_Pipeline_VITIS_LOOP_540_5_fu_605","ID" : "99","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_540_5","ID" : "100","Type" : "pipeline"},]},],
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_521_3_VITIS_LOOP_526_4","ID" : "101","Type" : "pipeline"},]},]},
			{"Name" : "fused_conv_block_Loop_VITIS_LOOP_685_1_proc_U0","ID" : "102","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_685_1","ID" : "103","Type" : "pipeline"},]},]},
		{"Name" : "grp_curve_to_buf_fu_157","ID" : "104","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_727_1","ID" : "105","Type" : "no",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_732_2","ID" : "106","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_curve_to_buf_Pipeline_VITIS_LOOP_735_3_fu_206","ID" : "107","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_735_3","ID" : "108","Type" : "pipeline"},]},]},
			{"Name" : "VITIS_LOOP_745_4","ID" : "109","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_747_5","ID" : "110","Type" : "no"},]},]},]},]},
	{"Name" : "grp_upsample_and_enhance_fu_402","ID" : "111","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_upsample_curves_fu_135","ID" : "112","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_229_1","ID" : "113","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_upsample_curves_Pipeline_VITIS_LOOP_249_4_fu_254","ID" : "114","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_249_4","ID" : "115","Type" : "pipeline"},]},],
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_239_2","ID" : "116","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_241_3","ID" : "117","Type" : "no"},]},]},]},
		{"Name" : "grp_input_to_img_buf_fu_155","ID" : "118","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_input_to_img_buf_Pipeline_VITIS_LOOP_765_1_fu_180","ID" : "119","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_765_1","ID" : "120","Type" : "pipeline"},]},
			{"Name" : "grp_input_to_img_buf_Pipeline_VITIS_LOOP_788_3_fu_203","ID" : "121","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_788_3","ID" : "122","Type" : "pipeline"},]},]},
		{"Name" : "grp_enhance_image_fu_168","ID" : "123","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_557_1","ID" : "124","Type" : "no",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_562_2","ID" : "125","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_577_3","ID" : "126","Type" : "no"},]},]},]},
		{"Name" : "grp_upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2_fu_178","ID" : "127","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_807_1_VITIS_LOOP_809_2","ID" : "128","Type" : "pipeline"},]},]},]
}]}