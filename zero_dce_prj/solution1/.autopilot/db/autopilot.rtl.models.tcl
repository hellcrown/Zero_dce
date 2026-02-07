set SynModuleInfo {
  {SRCNAME downsample_12x_Pipeline_VITIS_LOOP_193_3 MODELNAME downsample_12x_Pipeline_VITIS_LOOP_193_3 RTLNAME zero_dce_accel_downsample_12x_Pipeline_VITIS_LOOP_193_3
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
  {SRCNAME entry_proc MODELNAME entry_proc RTLNAME zero_dce_accel_entry_proc}
  {SRCNAME {run_layer_ddr_to_ddr<3, 16, 320>_Block_entry_proc} MODELNAME run_layer_ddr_to_ddr_3_16_320_Block_entry_proc RTLNAME zero_dce_accel_run_layer_ddr_to_ddr_3_16_320_Block_entry_proc
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_31ns_31ns_32_1_1 RTLNAME zero_dce_accel_mul_31ns_31ns_32_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME read_mem_to_stream_Pipeline_VITIS_LOOP_860_1 MODELNAME read_mem_to_stream_Pipeline_VITIS_LOOP_860_1 RTLNAME zero_dce_accel_read_mem_to_stream_Pipeline_VITIS_LOOP_860_1}
  {SRCNAME read_mem_to_stream MODELNAME read_mem_to_stream RTLNAME zero_dce_accel_read_mem_to_stream}
  {SRCNAME entry_proc18 MODELNAME entry_proc18 RTLNAME zero_dce_accel_entry_proc18}
  {SRCNAME depthwise_3x3_stream<320>.11 MODELNAME depthwise_3x3_stream_320_11 RTLNAME zero_dce_accel_depthwise_3x3_stream_320_11
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_16s_8s_24_1_1 RTLNAME zero_dce_accel_mul_16s_8s_24_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_320_11_e_conv1_depth_b_ROM_AUTO_1R RTLNAME zero_dce_accel_depthwise_3x3_stream_320_11_e_conv1_depth_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_320_11_e_conv1_depth_w_ROM_AUTO_1R RTLNAME zero_dce_accel_depthwise_3x3_stream_320_11_e_conv1_depth_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_320_11_outp_RAM_AUTO_1R1W RTLNAME zero_dce_accel_depthwise_3x3_stream_320_11_outp_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pointwise_1x1_stream.12_Pipeline_VITIS_LOOP_519_2 MODELNAME pointwise_1x1_stream_12_Pipeline_VITIS_LOOP_519_2 RTLNAME zero_dce_accel_pointwise_1x1_stream_12_Pipeline_VITIS_LOOP_519_2
    SUBMODULES {
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_12_Pipeline_VITIS_LOOP_519_2_e_conv1_point_b_ROM_AUTO_1R RTLNAME zero_dce_accel_pointwise_1x1_stream_12_Pipeline_VITIS_LOOP_519_2_e_conv1_point_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pointwise_1x1_stream.12_Pipeline_VITIS_LOOP_544_4 MODELNAME pointwise_1x1_stream_12_Pipeline_VITIS_LOOP_544_4 RTLNAME zero_dce_accel_pointwise_1x1_stream_12_Pipeline_VITIS_LOOP_544_4}
  {SRCNAME pointwise_1x1_stream.12 MODELNAME pointwise_1x1_stream_12 RTLNAME zero_dce_accel_pointwise_1x1_stream_12
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_16s_9s_25_1_1 RTLNAME zero_dce_accel_mul_16s_9s_25_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_12_e_conv1_point_w_ROM_AUTO_1R RTLNAME zero_dce_accel_pointwise_1x1_stream_12_e_conv1_point_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_12_p_RAM_AUTO_1R1W RTLNAME zero_dce_accel_pointwise_1x1_stream_12_p_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_12_local_out_RAM_1P_LUTRAM_1R1W RTLNAME zero_dce_accel_pointwise_1x1_stream_12_local_out_RAM_1P_LUTRAM_1R1W BINDTYPE storage TYPE ram_1p IMPL lutram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_12_o_RAM_AUTO_1R1W RTLNAME zero_dce_accel_pointwise_1x1_stream_12_o_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME fused_conv_block<320>_Block_entry_proc.3 MODELNAME fused_conv_block_320_Block_entry_proc_3 RTLNAME zero_dce_accel_fused_conv_block_320_Block_entry_proc_3}
  {SRCNAME activation_and_pack MODELNAME activation_and_pack RTLNAME zero_dce_accel_activation_and_pack
    SUBMODULES {
      {MODELNAME zero_dce_accel_flow_control_loop_pipe RTLNAME zero_dce_accel_flow_control_loop_pipe BINDTYPE interface TYPE internal_upc_flow_control INSTNAME zero_dce_accel_flow_control_loop_pipe_U}
    }
  }
  {SRCNAME fused_conv_block<320>.10 MODELNAME fused_conv_block_320_10 RTLNAME zero_dce_accel_fused_conv_block_320_10
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w31_d2_S RTLNAME zero_dce_accel_fifo_w31_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME tmp_s_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S RTLNAME zero_dce_accel_fifo_w31_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME tmp_15_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S RTLNAME zero_dce_accel_fifo_w31_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME tmp_16_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S RTLNAME zero_dce_accel_fifo_w31_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME tmp_17_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A RTLNAME zero_dce_accel_fifo_w256_d16_A BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME temp_s1_i_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S RTLNAME zero_dce_accel_fifo_w31_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME height_c_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S RTLNAME zero_dce_accel_fifo_w31_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME width_c_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A RTLNAME zero_dce_accel_fifo_w256_d16_A BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME temp_s2_i_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S RTLNAME zero_dce_accel_fifo_w32_d3_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_i_channel_U}
      {MODELNAME zero_dce_accel_start_for_pointwise_1x1_stream_12_U0 RTLNAME zero_dce_accel_start_for_pointwise_1x1_stream_12_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_pointwise_1x1_stream_12_U0_U}
    }
  }
  {SRCNAME write_and_store_ddr_Pipeline_VITIS_LOOP_691_1 MODELNAME write_and_store_ddr_Pipeline_VITIS_LOOP_691_1 RTLNAME zero_dce_accel_write_and_store_ddr_Pipeline_VITIS_LOOP_691_1}
  {SRCNAME write_and_store_ddr MODELNAME write_and_store_ddr RTLNAME zero_dce_accel_write_and_store_ddr}
  {SRCNAME {run_layer_ddr_to_ddr<3, 16, 320>} MODELNAME run_layer_ddr_to_ddr_3_16_320_s RTLNAME zero_dce_accel_run_layer_ddr_to_ddr_3_16_320_s
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w64_d5_S RTLNAME zero_dce_accel_fifo_w64_d5_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME out_ddr_c_U}
      {MODELNAME zero_dce_accel_fifo_w31_d3_S RTLNAME zero_dce_accel_fifo_w31_d3_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME height_c_U}
      {MODELNAME zero_dce_accel_fifo_w31_d3_S RTLNAME zero_dce_accel_fifo_w31_d3_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME width_c_U}
      {MODELNAME zero_dce_accel_fifo_w32_d2_S RTLNAME zero_dce_accel_fifo_w32_d2_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_c3_channel_U}
      {MODELNAME zero_dce_accel_fifo_w256_d4_S RTLNAME zero_dce_accel_fifo_w256_d4_S BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME s_in_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S_x RTLNAME zero_dce_accel_fifo_w32_d3_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_c_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x RTLNAME zero_dce_accel_fifo_w256_d16_A_x BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_comp_U}
      {MODELNAME zero_dce_accel_start_for_write_and_store_ddr_U0 RTLNAME zero_dce_accel_start_for_write_and_store_ddr_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_write_and_store_ddr_U0_U}
    }
  }
  {SRCNAME entry_proc19 MODELNAME entry_proc19 RTLNAME zero_dce_accel_entry_proc19}
  {SRCNAME {run_layer_ddr_to_ddr<16, 16, 320>_Block_entry_proc} MODELNAME run_layer_ddr_to_ddr_16_16_320_Block_entry_proc RTLNAME zero_dce_accel_run_layer_ddr_to_ddr_16_16_320_Block_entry_proc}
  {SRCNAME read_mem_to_stream.13_Pipeline_VITIS_LOOP_860_1 MODELNAME read_mem_to_stream_13_Pipeline_VITIS_LOOP_860_1 RTLNAME zero_dce_accel_read_mem_to_stream_13_Pipeline_VITIS_LOOP_860_1}
  {SRCNAME read_mem_to_stream.13 MODELNAME read_mem_to_stream_13 RTLNAME zero_dce_accel_read_mem_to_stream_13}
  {SRCNAME depthwise_3x3_stream<320>.8 MODELNAME depthwise_3x3_stream_320_8 RTLNAME zero_dce_accel_depthwise_3x3_stream_320_8
    SUBMODULES {
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_320_8_outp_RAM_AUTO_1R1W RTLNAME zero_dce_accel_depthwise_3x3_stream_320_8_outp_RAM_AUTO_1R1W BINDTYPE storage TYPE ram IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pointwise_1x1_stream.9_Pipeline_VITIS_LOOP_519_2 MODELNAME pointwise_1x1_stream_9_Pipeline_VITIS_LOOP_519_2 RTLNAME zero_dce_accel_pointwise_1x1_stream_9_Pipeline_VITIS_LOOP_519_2}
  {SRCNAME pointwise_1x1_stream.9_Pipeline_VITIS_LOOP_544_4 MODELNAME pointwise_1x1_stream_9_Pipeline_VITIS_LOOP_544_4 RTLNAME zero_dce_accel_pointwise_1x1_stream_9_Pipeline_VITIS_LOOP_544_4}
  {SRCNAME pointwise_1x1_stream.9 MODELNAME pointwise_1x1_stream_9 RTLNAME zero_dce_accel_pointwise_1x1_stream_9}
  {SRCNAME fused_conv_block<320>_Block_entry_proc.2 MODELNAME fused_conv_block_320_Block_entry_proc_2 RTLNAME zero_dce_accel_fused_conv_block_320_Block_entry_proc_2}
  {SRCNAME activation_and_pack.3 MODELNAME activation_and_pack_3 RTLNAME zero_dce_accel_activation_and_pack_3}
  {SRCNAME fused_conv_block<320>.7 MODELNAME fused_conv_block_320_7 RTLNAME zero_dce_accel_fused_conv_block_320_7
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x0 RTLNAME zero_dce_accel_fifo_w256_d16_A_x0 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME temp_s1_i_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x0 RTLNAME zero_dce_accel_fifo_w256_d16_A_x0 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME temp_s2_i_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S_x0 RTLNAME zero_dce_accel_fifo_w32_d3_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_i_channel_U}
    }
  }
  {SRCNAME write_and_store_ddr.14_Pipeline_VITIS_LOOP_691_1 MODELNAME write_and_store_ddr_14_Pipeline_VITIS_LOOP_691_1 RTLNAME zero_dce_accel_write_and_store_ddr_14_Pipeline_VITIS_LOOP_691_1}
  {SRCNAME write_and_store_ddr.14 MODELNAME write_and_store_ddr_14 RTLNAME zero_dce_accel_write_and_store_ddr_14}
  {SRCNAME {run_layer_ddr_to_ddr<16, 16, 320>} MODELNAME run_layer_ddr_to_ddr_16_16_320_s RTLNAME zero_dce_accel_run_layer_ddr_to_ddr_16_16_320_s
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w64_d5_S_x RTLNAME zero_dce_accel_fifo_w64_d5_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME out_ddr_c_U}
      {MODELNAME zero_dce_accel_fifo_w32_d2_S_x RTLNAME zero_dce_accel_fifo_w32_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_c3_channel_U}
      {MODELNAME zero_dce_accel_fifo_w256_d4_S_x RTLNAME zero_dce_accel_fifo_w256_d4_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME s_in_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S_x1 RTLNAME zero_dce_accel_fifo_w32_d3_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_c_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x1 RTLNAME zero_dce_accel_fifo_w256_d16_A_x1 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_comp_U}
      {MODELNAME zero_dce_accel_start_for_write_and_store_ddr_14_U0 RTLNAME zero_dce_accel_start_for_write_and_store_ddr_14_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_write_and_store_ddr_14_U0_U}
    }
  }
  {SRCNAME entry_proc22 MODELNAME entry_proc22 RTLNAME zero_dce_accel_entry_proc22}
  {SRCNAME {run_concat_layer_ddr<16, 16, 320>_Block_entry_proc} MODELNAME run_concat_layer_ddr_16_16_320_Block_entry_proc RTLNAME zero_dce_accel_run_concat_layer_ddr_16_16_320_Block_entry_proc}
  {SRCNAME read_add_mems_to_stream_Pipeline_VITIS_LOOP_881_1 MODELNAME read_add_mems_to_stream_Pipeline_VITIS_LOOP_881_1 RTLNAME zero_dce_accel_read_add_mems_to_stream_Pipeline_VITIS_LOOP_881_1}
  {SRCNAME read_add_mems_to_stream MODELNAME read_add_mems_to_stream RTLNAME zero_dce_accel_read_add_mems_to_stream}
  {SRCNAME depthwise_3x3_stream<320>.5 MODELNAME depthwise_3x3_stream_320_5 RTLNAME zero_dce_accel_depthwise_3x3_stream_320_5}
  {SRCNAME pointwise_1x1_stream.6_Pipeline_VITIS_LOOP_519_2 MODELNAME pointwise_1x1_stream_6_Pipeline_VITIS_LOOP_519_2 RTLNAME zero_dce_accel_pointwise_1x1_stream_6_Pipeline_VITIS_LOOP_519_2}
  {SRCNAME pointwise_1x1_stream.6_Pipeline_VITIS_LOOP_544_4 MODELNAME pointwise_1x1_stream_6_Pipeline_VITIS_LOOP_544_4 RTLNAME zero_dce_accel_pointwise_1x1_stream_6_Pipeline_VITIS_LOOP_544_4}
  {SRCNAME pointwise_1x1_stream.6 MODELNAME pointwise_1x1_stream_6 RTLNAME zero_dce_accel_pointwise_1x1_stream_6}
  {SRCNAME fused_conv_block<320>_Block_entry_proc.1 MODELNAME fused_conv_block_320_Block_entry_proc_1 RTLNAME zero_dce_accel_fused_conv_block_320_Block_entry_proc_1}
  {SRCNAME activation_and_pack.2 MODELNAME activation_and_pack_2 RTLNAME zero_dce_accel_activation_and_pack_2}
  {SRCNAME fused_conv_block<320>.4 MODELNAME fused_conv_block_320_4 RTLNAME zero_dce_accel_fused_conv_block_320_4
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x2 RTLNAME zero_dce_accel_fifo_w256_d16_A_x2 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME temp_s1_i_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x2 RTLNAME zero_dce_accel_fifo_w256_d16_A_x2 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME temp_s2_i_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S_x2 RTLNAME zero_dce_accel_fifo_w32_d3_S_x2 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_i_channel_U}
    }
  }
  {SRCNAME write_and_store_ddr.15_Pipeline_VITIS_LOOP_691_1 MODELNAME write_and_store_ddr_15_Pipeline_VITIS_LOOP_691_1 RTLNAME zero_dce_accel_write_and_store_ddr_15_Pipeline_VITIS_LOOP_691_1}
  {SRCNAME write_and_store_ddr.15 MODELNAME write_and_store_ddr_15 RTLNAME zero_dce_accel_write_and_store_ddr_15}
  {SRCNAME {run_concat_layer_ddr<16, 16, 320>} MODELNAME run_concat_layer_ddr_16_16_320_s RTLNAME zero_dce_accel_run_concat_layer_ddr_16_16_320_s
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w64_d5_S_x0 RTLNAME zero_dce_accel_fifo_w64_d5_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME out_ddr_c_U}
      {MODELNAME zero_dce_accel_fifo_w32_d2_S_x0 RTLNAME zero_dce_accel_fifo_w32_d2_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_c3_channel_U}
      {MODELNAME zero_dce_accel_fifo_w256_d4_S_x0 RTLNAME zero_dce_accel_fifo_w256_d4_S_x0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME s_sum_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S_x3 RTLNAME zero_dce_accel_fifo_w32_d3_S_x3 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_c_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x3 RTLNAME zero_dce_accel_fifo_w256_d16_A_x3 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_comp_U}
      {MODELNAME zero_dce_accel_start_for_write_and_store_ddr_15_U0 RTLNAME zero_dce_accel_start_for_write_and_store_ddr_15_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_write_and_store_ddr_15_U0_U}
    }
  }
  {SRCNAME entry_proc20 MODELNAME entry_proc20 RTLNAME zero_dce_accel_entry_proc20}
  {SRCNAME {run_curve_layer_ddr<16, 3, 320>_Block_entry_proc} MODELNAME run_curve_layer_ddr_16_3_320_Block_entry_proc RTLNAME zero_dce_accel_run_curve_layer_ddr_16_3_320_Block_entry_proc}
  {SRCNAME read_add_mems_to_stream.16_Pipeline_VITIS_LOOP_881_1 MODELNAME read_add_mems_to_stream_16_Pipeline_VITIS_LOOP_881_1 RTLNAME zero_dce_accel_read_add_mems_to_stream_16_Pipeline_VITIS_LOOP_881_1}
  {SRCNAME read_add_mems_to_stream.16 MODELNAME read_add_mems_to_stream_16 RTLNAME zero_dce_accel_read_add_mems_to_stream_16}
  {SRCNAME entry_proc21 MODELNAME entry_proc21 RTLNAME zero_dce_accel_entry_proc21}
  {SRCNAME depthwise_3x3_stream<320> MODELNAME depthwise_3x3_stream_320_s RTLNAME zero_dce_accel_depthwise_3x3_stream_320_s
    SUBMODULES {
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_320_s_e_conv7_depth_b_ROM_AUTO_1R RTLNAME zero_dce_accel_depthwise_3x3_stream_320_s_e_conv7_depth_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_depthwise_3x3_stream_320_s_e_conv7_depth_w_ROM_AUTO_1R RTLNAME zero_dce_accel_depthwise_3x3_stream_320_s_e_conv7_depth_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pointwise_1x1_stream_Pipeline_VITIS_LOOP_519_2 MODELNAME pointwise_1x1_stream_Pipeline_VITIS_LOOP_519_2 RTLNAME zero_dce_accel_pointwise_1x1_stream_Pipeline_VITIS_LOOP_519_2
    SUBMODULES {
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_Pipeline_VITIS_LOOP_519_2_e_conv7_point_b_ROM_AUTO_1R RTLNAME zero_dce_accel_pointwise_1x1_stream_Pipeline_VITIS_LOOP_519_2_e_conv7_point_b_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME pointwise_1x1_stream_Pipeline_VITIS_LOOP_544_4 MODELNAME pointwise_1x1_stream_Pipeline_VITIS_LOOP_544_4 RTLNAME zero_dce_accel_pointwise_1x1_stream_Pipeline_VITIS_LOOP_544_4}
  {SRCNAME pointwise_1x1_stream MODELNAME pointwise_1x1_stream RTLNAME zero_dce_accel_pointwise_1x1_stream
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_16s_7s_23_1_1 RTLNAME zero_dce_accel_mul_16s_7s_23_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_pointwise_1x1_stream_e_conv7_point_w_ROM_AUTO_1R RTLNAME zero_dce_accel_pointwise_1x1_stream_e_conv7_point_w_ROM_AUTO_1R BINDTYPE storage TYPE rom IMPL auto LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME fused_conv_block<320>_Block_entry_proc MODELNAME fused_conv_block_320_Block_entry_proc RTLNAME zero_dce_accel_fused_conv_block_320_Block_entry_proc}
  {SRCNAME activation_and_pack.1 MODELNAME activation_and_pack_1 RTLNAME zero_dce_accel_activation_and_pack_1}
  {SRCNAME fused_conv_block<320> MODELNAME fused_conv_block_320_s RTLNAME zero_dce_accel_fused_conv_block_320_s
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w31_d2_S_x RTLNAME zero_dce_accel_fifo_w31_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME tmp_s_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S_x RTLNAME zero_dce_accel_fifo_w31_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME tmp_18_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S_x RTLNAME zero_dce_accel_fifo_w31_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME tmp_19_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S_x RTLNAME zero_dce_accel_fifo_w31_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME tmp_20_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x4 RTLNAME zero_dce_accel_fifo_w256_d16_A_x4 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME temp_s1_i_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S_x RTLNAME zero_dce_accel_fifo_w31_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME height_c_U}
      {MODELNAME zero_dce_accel_fifo_w31_d2_S_x RTLNAME zero_dce_accel_fifo_w31_d2_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME width_c_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x4 RTLNAME zero_dce_accel_fifo_w256_d16_A_x4 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME temp_s2_i_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S_x4 RTLNAME zero_dce_accel_fifo_w32_d3_S_x4 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_i_channel_U}
      {MODELNAME zero_dce_accel_start_for_pointwise_1x1_stream_U0 RTLNAME zero_dce_accel_start_for_pointwise_1x1_stream_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_pointwise_1x1_stream_U0_U}
    }
  }
  {SRCNAME curve_to_buf_Pipeline_VITIS_LOOP_746_1 MODELNAME curve_to_buf_Pipeline_VITIS_LOOP_746_1 RTLNAME zero_dce_accel_curve_to_buf_Pipeline_VITIS_LOOP_746_1
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_16s_10s_26_1_1 RTLNAME zero_dce_accel_mul_16s_10s_26_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_sparsemux_9_3_16_1_1 RTLNAME zero_dce_accel_sparsemux_9_3_16_1_1 BINDTYPE op TYPE sparsemux IMPL onehotencoding_realdef}
      {MODELNAME zero_dce_accel_mul_16s_9ns_25_1_1 RTLNAME zero_dce_accel_mul_16s_9ns_25_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_mul_16s_10ns_26_1_1 RTLNAME zero_dce_accel_mul_16s_10ns_26_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_curve_to_buf_Pipeline_VITIS_LOOP_746_1_tanh_table_ROM_2P_BRAM_1R RTLNAME zero_dce_accel_curve_to_buf_Pipeline_VITIS_LOOP_746_1_tanh_table_ROM_2P_BRAM_1R BINDTYPE storage TYPE rom_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME curve_to_buf_Pipeline_VITIS_LOOP_774_4 MODELNAME curve_to_buf_Pipeline_VITIS_LOOP_774_4 RTLNAME zero_dce_accel_curve_to_buf_Pipeline_VITIS_LOOP_774_4
    SUBMODULES {
      {MODELNAME zero_dce_accel_sparsemux_15_3_16_1_1 RTLNAME zero_dce_accel_sparsemux_15_3_16_1_1 BINDTYPE op TYPE sparsemux IMPL compactencoding_dontcare}
    }
  }
  {SRCNAME curve_to_buf MODELNAME curve_to_buf RTLNAME zero_dce_accel_curve_to_buf}
  {SRCNAME {run_curve_layer_ddr<16, 3, 320>} MODELNAME run_curve_layer_ddr_16_3_320_s RTLNAME zero_dce_accel_run_curve_layer_ddr_16_3_320_s
    SUBMODULES {
      {MODELNAME zero_dce_accel_fifo_w64_d5_S_x1 RTLNAME zero_dce_accel_fifo_w64_d5_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME out_ddr_c_U}
      {MODELNAME zero_dce_accel_fifo_w31_d3_S_x RTLNAME zero_dce_accel_fifo_w31_d3_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME height_c_U}
      {MODELNAME zero_dce_accel_fifo_w31_d3_S_x RTLNAME zero_dce_accel_fifo_w31_d3_S_x BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME width_c_U}
      {MODELNAME zero_dce_accel_fifo_w32_d2_S_x1 RTLNAME zero_dce_accel_fifo_w32_d2_S_x1 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_c3_channel_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x5 RTLNAME zero_dce_accel_fifo_w256_d16_A_x5 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_sum_U}
      {MODELNAME zero_dce_accel_fifo_w32_d3_S_x5 RTLNAME zero_dce_accel_fifo_w32_d3_S_x5 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME mul_loc_c_U}
      {MODELNAME zero_dce_accel_fifo_w256_d16_A_x5 RTLNAME zero_dce_accel_fifo_w256_d16_A_x5 BINDTYPE storage TYPE fifo IMPL memory ALLOW_PRAGMA 1 INSTNAME s_curve_pw_U}
      {MODELNAME zero_dce_accel_start_for_curve_to_buf_U0 RTLNAME zero_dce_accel_start_for_curve_to_buf_U0 BINDTYPE storage TYPE fifo IMPL srl ALLOW_PRAGMA 1 INSTNAME start_for_curve_to_buf_U0_U}
    }
  }
  {SRCNAME upsample_curves_Pipeline_VITIS_LOOP_252_4 MODELNAME upsample_curves_Pipeline_VITIS_LOOP_252_4 RTLNAME zero_dce_accel_upsample_curves_Pipeline_VITIS_LOOP_252_4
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
  {SRCNAME input_to_img_buf_Pipeline_VITIS_LOOP_790_1 MODELNAME input_to_img_buf_Pipeline_VITIS_LOOP_790_1 RTLNAME zero_dce_accel_input_to_img_buf_Pipeline_VITIS_LOOP_790_1
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_24ns_26ns_49_1_1 RTLNAME zero_dce_accel_mul_24ns_26ns_49_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME input_to_img_buf_Pipeline_VITIS_LOOP_813_3 MODELNAME input_to_img_buf_Pipeline_VITIS_LOOP_813_3 RTLNAME zero_dce_accel_input_to_img_buf_Pipeline_VITIS_LOOP_813_3}
  {SRCNAME input_to_img_buf MODELNAME input_to_img_buf RTLNAME zero_dce_accel_input_to_img_buf}
  {SRCNAME enhance_image MODELNAME enhance_image RTLNAME zero_dce_accel_enhance_image
    SUBMODULES {
      {MODELNAME zero_dce_accel_mul_32s_17s_49_1_1 RTLNAME zero_dce_accel_mul_32s_17s_49_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_mul_12ns_11ns_23_1_1 RTLNAME zero_dce_accel_mul_12ns_11ns_23_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
      {MODELNAME zero_dce_accel_mul_16s_16s_32_1_1 RTLNAME zero_dce_accel_mul_16s_16s_32_1_1 BINDTYPE op TYPE mul IMPL auto LATENCY 0 ALLOW_PRAGMA 1}
    }
  }
  {SRCNAME upsample_and_enhance_Pipeline_VITIS_LOOP_832_1_VITIS_LOOP_834_2 MODELNAME upsample_and_enhance_Pipeline_VITIS_LOOP_832_1_VITIS_LOOP_834_2 RTLNAME zero_dce_accel_upsample_and_enhance_Pipeline_VITIS_LOOP_832_1_VITIS_LOOP_834_2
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
