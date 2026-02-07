set ModuleHierarchy {[{
"Name" : "zero_dce_accel","ID" : "0","Type" : "sequential",
"SubInsts" : [
	{"Name" : "grp_downsample_to_ddr_fu_290","ID" : "1","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_downsample_12x_fu_86","ID" : "2","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_175_1","ID" : "3","Type" : "no",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_179_2","ID" : "4","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_downsample_12x_Pipeline_VITIS_LOOP_193_3_fu_284","ID" : "5","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_193_3","ID" : "6","Type" : "pipeline"},]},]},]},]},]},
	{"Name" : "grp_run_layer_ddr_to_ddr_3_16_320_s_fu_304","ID" : "7","Type" : "dataflow",
		"SubInsts" : [
		{"Name" : "mul_loc_c3_channel_U","ID" : "8","Type" : "sequential"},
		{"Name" : "read_mem_to_stream_U0","ID" : "9","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_read_mem_to_stream_Pipeline_VITIS_LOOP_860_1_fu_84","ID" : "10","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_860_1","ID" : "11","Type" : "pipeline"},]},]},
		{"Name" : "fused_conv_block_320_10_U0","ID" : "12","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "entry_proc18_U0","ID" : "13","Type" : "sequential"},
			{"Name" : "depthwise_3x3_stream_320_11_U0","ID" : "14","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_418_1","ID" : "15","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_419_2","ID" : "16","Type" : "no",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_440_4","ID" : "17","Type" : "no",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_450_5","ID" : "18","Type" : "no",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_451_6","ID" : "19","Type" : "no"},]},]},]},]},]},
			{"Name" : "mul_loc_i_channel_U","ID" : "20","Type" : "sequential"},
			{"Name" : "pointwise_1x1_stream_12_U0","ID" : "21","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_504_1","ID" : "22","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_pointwise_1x1_stream_12_Pipeline_VITIS_LOOP_519_2_fu_594","ID" : "23","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_519_2","ID" : "24","Type" : "pipeline"},]},
				{"Name" : "grp_pointwise_1x1_stream_12_Pipeline_VITIS_LOOP_544_4_fu_601","ID" : "25","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_544_4","ID" : "26","Type" : "pipeline"},]},],
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_525_3_loop_relax","ID" : "27","Type" : "pipeline"},]},]},
			{"Name" : "activation_and_pack_U0","ID" : "28","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_668_1","ID" : "29","Type" : "pipeline"},]},]},
		{"Name" : "entry_proc_U0","ID" : "30","Type" : "sequential"},
		{"Name" : "write_and_store_ddr_U0","ID" : "31","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_write_and_store_ddr_Pipeline_VITIS_LOOP_691_1_fu_75","ID" : "32","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_691_1","ID" : "33","Type" : "pipeline"},]},]},]},
	{"Name" : "grp_run_layer_ddr_to_ddr_16_16_320_s_fu_324","ID" : "34","Type" : "dataflow",
		"SubInsts" : [
		{"Name" : "mul_loc_c3_channel_U","ID" : "35","Type" : "sequential"},
		{"Name" : "read_mem_to_stream_13_U0","ID" : "36","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_read_mem_to_stream_13_Pipeline_VITIS_LOOP_860_1_fu_84","ID" : "37","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_860_1","ID" : "38","Type" : "pipeline"},]},]},
		{"Name" : "fused_conv_block_320_7_U0","ID" : "39","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "depthwise_3x3_stream_320_8_U0","ID" : "40","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_418_1","ID" : "41","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_419_2","ID" : "42","Type" : "no",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_440_4","ID" : "43","Type" : "no",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_450_5","ID" : "44","Type" : "no",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_451_6","ID" : "45","Type" : "no"},]},]},]},]},]},
			{"Name" : "pointwise_1x1_stream_9_U0","ID" : "46","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_504_1","ID" : "47","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_pointwise_1x1_stream_9_Pipeline_VITIS_LOOP_519_2_fu_584","ID" : "48","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_519_2","ID" : "49","Type" : "pipeline"},]},
				{"Name" : "grp_pointwise_1x1_stream_9_Pipeline_VITIS_LOOP_544_4_fu_591","ID" : "50","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_544_4","ID" : "51","Type" : "pipeline"},]},],
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_525_3_loop_relax","ID" : "52","Type" : "pipeline"},]},]},
			{"Name" : "mul_loc_i_channel_U","ID" : "53","Type" : "sequential"},
			{"Name" : "activation_and_pack_3_U0","ID" : "54","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_668_1","ID" : "55","Type" : "pipeline"},]},]},
		{"Name" : "entry_proc19_U0","ID" : "56","Type" : "sequential"},
		{"Name" : "write_and_store_ddr_14_U0","ID" : "57","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_write_and_store_ddr_14_Pipeline_VITIS_LOOP_691_1_fu_75","ID" : "58","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_691_1","ID" : "59","Type" : "pipeline"},]},]},]},
	{"Name" : "grp_run_concat_layer_ddr_16_16_320_s_fu_352","ID" : "60","Type" : "dataflow",
		"SubInsts" : [
		{"Name" : "mul_loc_c3_channel_U","ID" : "61","Type" : "sequential"},
		{"Name" : "read_add_mems_to_stream_U0","ID" : "62","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_read_add_mems_to_stream_Pipeline_VITIS_LOOP_881_1_fu_82","ID" : "63","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_881_1","ID" : "64","Type" : "pipeline"},]},]},
		{"Name" : "fused_conv_block_320_4_U0","ID" : "65","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "depthwise_3x3_stream_320_5_U0","ID" : "66","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_418_1","ID" : "67","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_419_2","ID" : "68","Type" : "no",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_440_4","ID" : "69","Type" : "no",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_450_5","ID" : "70","Type" : "no",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_451_6","ID" : "71","Type" : "no"},]},]},]},]},]},
			{"Name" : "pointwise_1x1_stream_6_U0","ID" : "72","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_504_1","ID" : "73","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_pointwise_1x1_stream_6_Pipeline_VITIS_LOOP_519_2_fu_584","ID" : "74","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_519_2","ID" : "75","Type" : "pipeline"},]},
				{"Name" : "grp_pointwise_1x1_stream_6_Pipeline_VITIS_LOOP_544_4_fu_591","ID" : "76","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_544_4","ID" : "77","Type" : "pipeline"},]},],
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_525_3_loop_relax","ID" : "78","Type" : "pipeline"},]},]},
			{"Name" : "mul_loc_i_channel_U","ID" : "79","Type" : "sequential"},
			{"Name" : "activation_and_pack_2_U0","ID" : "80","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_668_1","ID" : "81","Type" : "pipeline"},]},]},
		{"Name" : "entry_proc22_U0","ID" : "82","Type" : "sequential"},
		{"Name" : "write_and_store_ddr_15_U0","ID" : "83","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_write_and_store_ddr_15_Pipeline_VITIS_LOOP_691_1_fu_75","ID" : "84","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_691_1","ID" : "85","Type" : "pipeline"},]},]},]},
	{"Name" : "grp_run_curve_layer_ddr_16_3_320_s_fu_377","ID" : "86","Type" : "dataflow",
		"SubInsts" : [
		{"Name" : "mul_loc_c3_channel_U","ID" : "87","Type" : "sequential"},
		{"Name" : "read_add_mems_to_stream_16_U0","ID" : "88","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_read_add_mems_to_stream_16_Pipeline_VITIS_LOOP_881_1_fu_82","ID" : "89","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_881_1","ID" : "90","Type" : "pipeline"},]},]},
		{"Name" : "fused_conv_block_320_U0","ID" : "91","Type" : "dataflow",
			"SubInsts" : [
			{"Name" : "entry_proc21_U0","ID" : "92","Type" : "sequential"},
			{"Name" : "depthwise_3x3_stream_320_U0","ID" : "93","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_418_1","ID" : "94","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_419_2","ID" : "95","Type" : "no",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_440_4","ID" : "96","Type" : "no",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_450_5","ID" : "97","Type" : "no",
							"SubLoops" : [
							{"Name" : "VITIS_LOOP_451_6","ID" : "98","Type" : "no"},]},]},]},]},]},
			{"Name" : "mul_loc_i_channel_U","ID" : "99","Type" : "sequential"},
			{"Name" : "pointwise_1x1_stream_U0","ID" : "100","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_504_1","ID" : "101","Type" : "no",
				"SubInsts" : [
				{"Name" : "grp_pointwise_1x1_stream_Pipeline_VITIS_LOOP_519_2_fu_598","ID" : "102","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_519_2","ID" : "103","Type" : "pipeline"},]},
				{"Name" : "grp_pointwise_1x1_stream_Pipeline_VITIS_LOOP_544_4_fu_605","ID" : "104","Type" : "sequential",
						"SubLoops" : [
						{"Name" : "VITIS_LOOP_544_4","ID" : "105","Type" : "pipeline"},]},],
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_525_3_loop_relax","ID" : "106","Type" : "pipeline"},]},]},
			{"Name" : "activation_and_pack_1_U0","ID" : "107","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_668_1","ID" : "108","Type" : "pipeline"},]},]},
		{"Name" : "entry_proc20_U0","ID" : "109","Type" : "sequential"},
		{"Name" : "curve_to_buf_U0","ID" : "110","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_curve_to_buf_Pipeline_VITIS_LOOP_746_1_fu_138","ID" : "111","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_746_1","ID" : "112","Type" : "pipeline"},]},
			{"Name" : "grp_curve_to_buf_Pipeline_VITIS_LOOP_774_4_fu_159","ID" : "113","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_774_4","ID" : "114","Type" : "pipeline"},]},]},]},
	{"Name" : "grp_upsample_and_enhance_fu_402","ID" : "115","Type" : "sequential",
		"SubInsts" : [
		{"Name" : "grp_upsample_curves_fu_131","ID" : "116","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_232_1","ID" : "117","Type" : "no",
			"SubInsts" : [
			{"Name" : "grp_upsample_curves_Pipeline_VITIS_LOOP_252_4_fu_248","ID" : "118","Type" : "sequential",
					"SubLoops" : [
					{"Name" : "VITIS_LOOP_252_4","ID" : "119","Type" : "pipeline"},]},],
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_242_2","ID" : "120","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_244_3","ID" : "121","Type" : "no"},]},]},]},
		{"Name" : "grp_input_to_img_buf_fu_149","ID" : "122","Type" : "sequential",
			"SubInsts" : [
			{"Name" : "grp_input_to_img_buf_Pipeline_VITIS_LOOP_790_1_fu_182","ID" : "123","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_790_1","ID" : "124","Type" : "pipeline"},]},
			{"Name" : "grp_input_to_img_buf_Pipeline_VITIS_LOOP_813_3_fu_205","ID" : "125","Type" : "sequential",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_813_3","ID" : "126","Type" : "pipeline"},]},]},
		{"Name" : "grp_enhance_image_fu_162","ID" : "127","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_561_1","ID" : "128","Type" : "no",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_566_2","ID" : "129","Type" : "no",
				"SubLoops" : [
				{"Name" : "VITIS_LOOP_581_3","ID" : "130","Type" : "no"},]},]},]},
		{"Name" : "grp_upsample_and_enhance_Pipeline_VITIS_LOOP_832_1_VITIS_LOOP_834_2_fu_172","ID" : "131","Type" : "sequential",
			"SubLoops" : [
			{"Name" : "VITIS_LOOP_832_1_VITIS_LOOP_834_2","ID" : "132","Type" : "pipeline"},]},]},]
}]}