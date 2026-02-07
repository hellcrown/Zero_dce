set SynModuleInfo {
  {SRCNAME downsample_12x_Pipeline_VITIS_LOOP_190_3 MODELNAME downsample_12x_Pipeline_VITIS_LOOP_190_3 RTLNAME zero_dce_accel_downsample_12x_Pipeline_VITIS_LOOP_190_3
    SUBMODULES {
      {MODELNAME zero_dce_accel_partset_128ns_128ns_16ns_32ns_128_1_1 RTLNAME zero_dce_accel_partset_128ns_128ns_16ns_32ns_128_1_1 BINDTYPE op TYPE partset IMPL auto}
      {MODELNAME zero_dce_accel_flow_control_loop_pipe_sequential_init RTLNAME zero_dce_accel_flow_control_loop_pipe_sequential_init BINDTYPE interface TYPE internal_upc_flow_control INSTNAME zero_dce_accel_flow_control_loop_pipe_sequential_init_U}
    }
  }
  {SRCNAME downsample_12x MODELNAME downsample_12x RTLNAME zero_dce_accel_downsample_12x
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_10ns_12ns_21_1_1 RTLNAME zero_dce_accel_mul_10ns_12ns_21_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_mul_11ns_10ns_20_1_1 RTLNAME zero_dce_accel_mul_11ns_10ns_20_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME downsample_to_ddr MODELNAME downsample_to_ddr RTLNAME zero_dce_accel_downsample_to_ddr}
  {SRCNAME read_mem_to_stream_Pipeline_VITIS_LOOP_835_1 MODELNAME read_mem_to_stream_Pipeline_VITIS_LOOP_835_1 RTLNAME zero_dce_accel_read_mem_to_stream_Pipeline_VITIS_LOOP_835_1}
  {SRCNAME read_mem_to_stream MODELNAME read_mem_to_stream RTLNAME zero_dce_accel_read_mem_to_stream}
  {SRCNAME depthwise_3x3_stream.6 MODELNAME depthwise_3x3_stream_6 RTLNAME zero_dce_accel_depthwise_3x3_stream_6
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_16s_8s_24_1_1 RTLNAME zero_dce_accel_mul_16s_8s_24_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_6_e_conv1_depth_b_ROM_AUTO_1R RTLNAME zero_dce_accel_depthwise_3x3_stream_6_e_conv1_depth_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_6_e_conv1_depth_w_ROM_AUTO_1R RTLNAME zero_dce_accel_depthwise_3x3_stream_6_e_conv1_depth_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_6_outp_RAM_AUTO_1R1W RTLNAME zero_dce_accel_depthwise_3x3_stream_6_outp_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pointwise_1x1_stream.7_Pipeline_VITIS_LOOP_515_2 MODELNAME pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_515_2 RTLNAME zero_dce_accel_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_515_2
    SUBMODULES {
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_515_2_e_conv1_point_b_ROM_AUTO_1R RTLNAME zero_dce_accel_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_515_2_e_conv1_point_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pointwise_1x1_stream.7_Pipeline_VITIS_LOOP_540_5 MODELNAME pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_540_5 RTLNAME zero_dce_accel_pointwise_1x1_stream_7_Pipeline_VITIS_LOOP_540_5}
  {SRCNAME pointwise_1x1_stream.7 MODELNAME pointwise_1x1_stream_7 RTLNAME zero_dce_accel_pointwise_1x1_stream_7
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_31ns_31ns_32_1_1 RTLNAME zero_dce_accel_mul_31ns_31ns_32_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_mul_16s_9s_25_1_1 RTLNAME zero_dce_accel_mul_16s_9s_25_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_7_e_conv1_point_w_ROM_AUTO_1R RTLNAME zero_dce_accel_pointwise_1x1_stream_7_e_conv1_point_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_7_p_RAM_AUTO_1R1W RTLNAME zero_dce_accel_pointwise_1x1_stream_7_p_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_7_local_out_RAM_1P_LUTRAM_1R1W RTLNAME zero_dce_accel_pointwise_1x1_stream_7_local_out_RAM_1P_LUTRAM_1R1W BINDTYPE storage TYPE ram_1p IMPL lutram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_7_o_RAM_AUTO_1R1W RTLNAME zero_dce_accel_pointwise_1x1_stream_7_o_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME fused_conv_block_Block_entry_proc.6 MODELNAME fused_conv_block_Block_entry_proc_6 RTLNAME zero_dce_accel_fused_conv_block_Block_entry_proc_6}
  {SRCNAME fused_conv_block_Loop_VITIS_LOOP_685_1_proc.3 MODELNAME fused_conv_block_Loop_VITIS_LOOP_685_1_proc_3 RTLNAME zero_dce_accel_fused_conv_block_Loop_VITIS_LOOP_685_1_proc_3
    SUBMODULES {
      {MODELNAME zero_dce_accel_flow_control_loop_pipe RTLNAME zero_dce_accel_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME zero_dce_accel_flow_control_loop_pipe_U}
    }
  }
  {SRCNAME fused_conv_block.5 MODELNAME fused_conv_block_5 RTLNAME zero_dce_accel_fused_conv_block_5
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w256_d4_S RTLNAME zero_dce_accel_fifo_w256_d4_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME temp_stream_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S RTLNAME zero_dce_accel_fifo_w31_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME height_c_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S RTLNAME zero_dce_accel_fifo_w31_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME width_c_U}
      {MODELNAME zero_dce_accel_fifo_w256_d4_S RTLNAME zero_dce_accel_fifo_w256_d4_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME temp_stream2_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S RTLNAME zero_dce_accel_fifo_w32_d3_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_channel_U}
      {MODELNAME zero_dce_accel_start_for_pointwise_1x1_stream_7_U0 RTLNAME zero_dce_accel_start_for_pointwise_1x1_stream_7_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_pointwise_1x1_stream_7_U0_U}
    }
  }
  {SRCNAME write_stream_to_mem_Pipeline_VITIS_LOOP_856_1 MODELNAME write_stream_to_mem_Pipeline_VITIS_LOOP_856_1 RTLNAME zero_dce_accel_write_stream_to_mem_Pipeline_VITIS_LOOP_856_1}
  {SRCNAME write_stream_to_mem MODELNAME write_stream_to_mem RTLNAME zero_dce_accel_write_stream_to_mem}
  {SRCNAME {run_layer_ddr_to_ddr<3, 16>} MODELNAME run_layer_ddr_to_ddr_3_16_s RTLNAME zero_dce_accel_run_layer_ddr_to_ddr_3_16_s
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w256_d16_A RTLNAME zero_dce_accel_fifo_w256_d16_A BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_in_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A RTLNAME zero_dce_accel_fifo_w256_d16_A BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_out_U}
    }
  }
  {SRCNAME depthwise_3x3_stream MODELNAME depthwise_3x3_stream RTLNAME zero_dce_accel_depthwise_3x3_stream
    SUBMODULES {
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_outp_RAM_AUTO_1R1W RTLNAME zero_dce_accel_depthwise_3x3_stream_outp_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pointwise_1x1_stream.4_Pipeline_VITIS_LOOP_515_2 MODELNAME pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_515_2 RTLNAME zero_dce_accel_pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_515_2}
  {SRCNAME pointwise_1x1_stream.4_Pipeline_VITIS_LOOP_540_5 MODELNAME pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_540_5 RTLNAME zero_dce_accel_pointwise_1x1_stream_4_Pipeline_VITIS_LOOP_540_5}
  {SRCNAME pointwise_1x1_stream.4 MODELNAME pointwise_1x1_stream_4 RTLNAME zero_dce_accel_pointwise_1x1_stream_4}
  {SRCNAME fused_conv_block_Block_entry_proc.5 MODELNAME fused_conv_block_Block_entry_proc_5 RTLNAME zero_dce_accel_fused_conv_block_Block_entry_proc_5}
  {SRCNAME fused_conv_block_Loop_VITIS_LOOP_685_1_proc.2 MODELNAME fused_conv_block_Loop_VITIS_LOOP_685_1_proc_2 RTLNAME zero_dce_accel_fused_conv_block_Loop_VITIS_LOOP_685_1_proc_2}
  {SRCNAME fused_conv_block.3 MODELNAME fused_conv_block_3 RTLNAME zero_dce_accel_fused_conv_block_3
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w256_d4_S_x RTLNAME zero_dce_accel_fifo_w256_d4_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME temp_stream_U}
      {MODELNAME zero_dce_accel_fifo_w256_d4_S_x RTLNAME zero_dce_accel_fifo_w256_d4_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME temp_stream2_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S_x RTLNAME zero_dce_accel_fifo_w32_d3_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_channel_U}
    }
  }
  {SRCNAME {run_layer_ddr_to_ddr<16, 16>} MODELNAME run_layer_ddr_to_ddr_16_16_s RTLNAME zero_dce_accel_run_layer_ddr_to_ddr_16_16_s
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x RTLNAME zero_dce_accel_fifo_w256_d16_A_x BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_in_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x RTLNAME zero_dce_accel_fifo_w256_d16_A_x BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_out_U}
    }
  }
  {SRCNAME concat_op MODELNAME concat_op RTLNAME zero_dce_accel_concat_op}
  {SRCNAME depthwise_3x3_stream.86 MODELNAME depthwise_3x3_stream_86 RTLNAME zero_dce_accel_depthwise_3x3_stream_86}
  {SRCNAME pointwise_1x1_stream.2_Pipeline_VITIS_LOOP_515_2 MODELNAME pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_515_2 RTLNAME zero_dce_accel_pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_515_2}
  {SRCNAME pointwise_1x1_stream.2_Pipeline_VITIS_LOOP_540_5 MODELNAME pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_540_5 RTLNAME zero_dce_accel_pointwise_1x1_stream_2_Pipeline_VITIS_LOOP_540_5}
  {SRCNAME pointwise_1x1_stream.2 MODELNAME pointwise_1x1_stream_2 RTLNAME zero_dce_accel_pointwise_1x1_stream_2}
  {SRCNAME fused_conv_block_Block_entry_proc.4 MODELNAME fused_conv_block_Block_entry_proc_4 RTLNAME zero_dce_accel_fused_conv_block_Block_entry_proc_4}
  {SRCNAME fused_conv_block_Loop_VITIS_LOOP_685_1_proc.1 MODELNAME fused_conv_block_Loop_VITIS_LOOP_685_1_proc_1 RTLNAME zero_dce_accel_fused_conv_block_Loop_VITIS_LOOP_685_1_proc_1}
  {SRCNAME fused_conv_block.1 MODELNAME fused_conv_block_1 RTLNAME zero_dce_accel_fused_conv_block_1
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w256_d4_S_x0 RTLNAME zero_dce_accel_fifo_w256_d4_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME temp_stream_U}
      {MODELNAME zero_dce_accel_fifo_w256_d4_S_x0 RTLNAME zero_dce_accel_fifo_w256_d4_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME temp_stream2_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S_x0 RTLNAME zero_dce_accel_fifo_w32_d3_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_channel_U}
    }
  }
  {SRCNAME {run_concat_layer_ddr<16, 16>} MODELNAME run_concat_layer_ddr_16_16_s RTLNAME zero_dce_accel_run_concat_layer_ddr_16_16_s
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x0 RTLNAME zero_dce_accel_fifo_w256_d16_A_x0 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_main_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x0 RTLNAME zero_dce_accel_fifo_w256_d16_A_x0 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_skip_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x0 RTLNAME zero_dce_accel_fifo_w256_d16_A_x0 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_sum_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x0 RTLNAME zero_dce_accel_fifo_w256_d16_A_x0 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_out_U}
    }
  }
  {SRCNAME depthwise_3x3_stream.8 MODELNAME depthwise_3x3_stream_8 RTLNAME zero_dce_accel_depthwise_3x3_stream_8
    SUBMODULES {
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_8_e_conv7_depth_b_ROM_AUTO_1R RTLNAME zero_dce_accel_depthwise_3x3_stream_8_e_conv7_depth_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_8_e_conv7_depth_w_ROM_AUTO_1R RTLNAME zero_dce_accel_depthwise_3x3_stream_8_e_conv7_depth_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2 MODELNAME pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2 RTLNAME zero_dce_accel_pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2
    SUBMODULES {
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2_e_conv7_point_b_ROM_AUTO_1R RTLNAME zero_dce_accel_pointwise_1x1_stream_Pipeline_VITIS_LOOP_515_2_e_conv7_point_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pointwise_1x1_stream_Pipeline_VITIS_LOOP_540_5 MODELNAME pointwise_1x1_stream_Pipeline_VITIS_LOOP_540_5 RTLNAME zero_dce_accel_pointwise_1x1_stream_Pipeline_VITIS_LOOP_540_5}
  {SRCNAME pointwise_1x1_stream MODELNAME pointwise_1x1_stream RTLNAME zero_dce_accel_pointwise_1x1_stream
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_16s_7s_23_1_1 RTLNAME zero_dce_accel_mul_16s_7s_23_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_e_conv7_point_w_ROM_AUTO_1R RTLNAME zero_dce_accel_pointwise_1x1_stream_e_conv7_point_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME fused_conv_block_Block_entry_proc MODELNAME fused_conv_block_Block_entry_proc RTLNAME zero_dce_accel_fused_conv_block_Block_entry_proc}
  {SRCNAME fused_conv_block_Loop_VITIS_LOOP_685_1_proc MODELNAME fused_conv_block_Loop_VITIS_LOOP_685_1_proc RTLNAME zero_dce_accel_fused_conv_block_Loop_VITIS_LOOP_685_1_proc}
  {SRCNAME fused_conv_block MODELNAME fused_conv_block RTLNAME zero_dce_accel_fused_conv_block
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w256_d4_S_x1 RTLNAME zero_dce_accel_fifo_w256_d4_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME temp_stream_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S_x RTLNAME zero_dce_accel_fifo_w31_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME height_c_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S_x RTLNAME zero_dce_accel_fifo_w31_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME width_c_U}
      {MODELNAME zero_dce_accel_fifo_w256_d4_S_x1 RTLNAME zero_dce_accel_fifo_w256_d4_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME temp_stream2_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S_x1 RTLNAME zero_dce_accel_fifo_w32_d3_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_channel_U}
      {MODELNAME zero_dce_accel_start_for_pointwise_1x1_stream_U0 RTLNAME zero_dce_accel_start_for_pointwise_1x1_stream_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_pointwise_1x1_stream_U0_U}
    }
  }
  {SRCNAME curve_to_buf_Pipeline_VITIS_LOOP_735_3 MODELNAME curve_to_buf_Pipeline_VITIS_LOOP_735_3 RTLNAME zero_dce_accel_curve_to_buf_Pipeline_VITIS_LOOP_735_3
    SUBMODULES {
      {MODELNAME zero_dce_accel_sparsemux_7_2_16_1_1 RTLNAME zero_dce_accel_sparsemux_7_2_16_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME zero_dce_accel_mul_16s_10s_26_1_1 RTLNAME zero_dce_accel_mul_16s_10s_26_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_sparsemux_9_3_16_1_1 RTLNAME zero_dce_accel_sparsemux_9_3_16_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME zero_dce_accel_mul_16s_9ns_25_1_1 RTLNAME zero_dce_accel_mul_16s_9ns_25_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_curve_to_buf_Pipeline_VITIS_LOOP_735_3_tanh_table_ROM_2P_BRAM_1R RTLNAME zero_dce_accel_curve_to_buf_Pipeline_VITIS_LOOP_735_3_tanh_table_ROM_2P_BRAM_1R BINDTYPE storage TYPE rom_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_curve_to_buf_Pipeline_VITIS_LOOP_735_3_rgb_gain_ROM_AUTO_1R RTLNAME zero_dce_accel_curve_to_buf_Pipeline_VITIS_LOOP_735_3_rgb_gain_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME curve_to_buf MODELNAME curve_to_buf RTLNAME zero_dce_accel_curve_to_buf
    SUBMODULES {
      {MODELNAME zero_dce_accel_curve_to_buf_local_buf_RAM_1P_LUTRAM_1R1W RTLNAME zero_dce_accel_curve_to_buf_local_buf_RAM_1P_LUTRAM_1R1W BINDTYPE storage TYPE ram_1p IMPL lutram LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME {run_curve_layer_ddr<16, 3>} MODELNAME run_curve_layer_ddr_16_3_s RTLNAME zero_dce_accel_run_curve_layer_ddr_16_3_s
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x1 RTLNAME zero_dce_accel_fifo_w256_d16_A_x1 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_main_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x1 RTLNAME zero_dce_accel_fifo_w256_d16_A_x1 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_skip_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x1 RTLNAME zero_dce_accel_fifo_w256_d16_A_x1 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_sum_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x1 RTLNAME zero_dce_accel_fifo_w256_d16_A_x1 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_curve_pw_U}
    }
  }
  {SRCNAME upsample_curves_Pipeline_VITIS_LOOP_249_4 MODELNAME upsample_curves_Pipeline_VITIS_LOOP_249_4 RTLNAME zero_dce_accel_upsample_curves_Pipeline_VITIS_LOOP_249_4
    SUBMODULES {
      {MODELNAME zero_dce_accel_sdiv_12ns_32ns_32_16_1 RTLNAME zero_dce_accel_sdiv_12ns_32ns_32_16_1 BINDTYPE op TYPE sdiv IMPL auto LATENCY 15 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME upsample_curves MODELNAME upsample_curves RTLNAME zero_dce_accel_upsample_curves
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_31ns_11s_32_1_1 RTLNAME zero_dce_accel_mul_31ns_11s_32_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_sdiv_32ns_32ns_32_36_seq_1 RTLNAME zero_dce_accel_sdiv_32ns_32ns_32_36_seq_1 BINDTYPE op TYPE sdiv IMPL auto_seq LATENCY 35 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_sdiv_11ns_32ns_32_15_seq_1 RTLNAME zero_dce_accel_sdiv_11ns_32ns_32_15_seq_1 BINDTYPE op TYPE sdiv IMPL auto_seq LATENCY 14 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_partselect_16ns_128ns_32ns_16_1_1 RTLNAME zero_dce_accel_partselect_16ns_128ns_32ns_16_1_1 BINDTYPE op TYPE partselect IMPL auto}
      {MODELNAME zero_dce_accel_upsample_curves_line_buf_1_1_RAM_1P_BRAM_1R1W RTLNAME zero_dce_accel_upsample_curves_line_buf_1_1_RAM_1P_BRAM_1R1W BINDTYPE storage TYPE ram_1p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME input_to_img_buf_Pipeline_VITIS_LOOP_765_1 MODELNAME input_to_img_buf_Pipeline_VITIS_LOOP_765_1 RTLNAME zero_dce_accel_input_to_img_buf_Pipeline_VITIS_LOOP_765_1
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_24ns_26ns_49_1_1 RTLNAME zero_dce_accel_mul_24ns_26ns_49_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME input_to_img_buf_Pipeline_VITIS_LOOP_788_3 MODELNAME input_to_img_buf_Pipeline_VITIS_LOOP_788_3 RTLNAME zero_dce_accel_input_to_img_buf_Pipeline_VITIS_LOOP_788_3}
  {SRCNAME input_to_img_buf MODELNAME input_to_img_buf RTLNAME zero_dce_accel_input_to_img_buf}
  {SRCNAME enhance_image MODELNAME enhance_image RTLNAME zero_dce_accel_enhance_image
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_32s_17s_49_1_1 RTLNAME zero_dce_accel_mul_32s_17s_49_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_mul_12ns_11ns_23_1_1 RTLNAME zero_dce_accel_mul_12ns_11ns_23_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_mul_16s_16s_32_1_1 RTLNAME zero_dce_accel_mul_16s_16s_32_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2 MODELNAME upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2 RTLNAME zero_dce_accel_upsample_and_enhance_Pipeline_VITIS_LOOP_807_1_VITIS_LOOP_809_2
    SUBMODULES {
      {MODELNAME zero_dce_accel_mac_muladd_11ns_10ns_11ns_20_4_1 RTLNAME zero_dce_accel_mac_muladd_11ns_10ns_11ns_20_4_1 BINDTYPE op TYPE all IMPL dsp_slice LATENCY 3}
    }
  }
  {SRCNAME upsample_and_enhance MODELNAME upsample_and_enhance RTLNAME zero_dce_accel_upsample_and_enhance
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_11ns_10ns_21_1_1 RTLNAME zero_dce_accel_mul_11ns_10ns_21_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME zero_dce_accel MODELNAME zero_dce_accel RTLNAME zero_dce_accel IS_TOP 1
    SUBMODULES {
      {MODELNAME zero_dce_accel_line_buf_RAM_1P_BRAM_1R1W RTLNAME zero_dce_accel_line_buf_RAM_1P_BRAM_1R1W BINDTYPE storage TYPE ram_1p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv2_depth_w_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv2_depth_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv2_depth_b_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv2_depth_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv2_point_w_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv2_point_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv2_point_b_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv2_point_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv3_depth_w_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv3_depth_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv3_depth_b_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv3_depth_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv3_point_w_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv3_point_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv3_point_b_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv3_point_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv4_depth_w_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv4_depth_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv4_depth_b_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv4_depth_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv4_point_w_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv4_point_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv4_point_b_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv4_point_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv5_depth_w_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv5_depth_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv5_depth_b_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv5_depth_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv5_point_w_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv5_point_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv5_point_b_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv5_point_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv6_depth_w_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv6_depth_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv6_depth_b_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv6_depth_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv6_point_w_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv6_point_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_e_conv6_point_b_ROM_AUTO_1R RTLNAME zero_dce_accel_e_conv6_point_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_gmem0_m_axi RTLNAME zero_dce_accel_gmem0_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME zero_dce_accel_gmem1_m_axi RTLNAME zero_dce_accel_gmem1_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME zero_dce_accel_gmem2_m_axi RTLNAME zero_dce_accel_gmem2_m_axi BINDTYPE interface TYPE adapter IMPL m_axi}
      {MODELNAME zero_dce_accel_control_s_axi RTLNAME zero_dce_accel_control_s_axi BINDTYPE interface TYPE interface_s_axilite}
    }
  }
}
