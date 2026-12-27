-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.1 (win64) Build 5076996 Wed May 22 18:37:14 MDT 2024
-- Date        : Tue Dec 22 00:58:46 2026
-- Host        : LAPTOP-40D58T2P running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/FPT/Documents/VIVADO/TKHTN/TKHTN_De70/TKHTN_De70.gen/sources_1/bd/design_de_70/ip/design_de_70_seqdetect_ip_0_0/design_de_70_seqdetect_ip_0_0_sim_netlist.vhdl
-- Design      : design_de_70_seqdetect_ip_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7a35ticsg324-1L
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_de_70_seqdetect_ip_0_0_seqdetect_core is
  port (
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    match_led : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 31 downto 0 );
    Q : in STD_LOGIC_VECTOR ( 17 downto 0 );
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    \axi_rdata_reg[21]\ : in STD_LOGIC_VECTOR ( 21 downto 0 );
    sel0 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \stream_buf_reg[31]_0\ : in STD_LOGIC_VECTOR ( 31 downto 0 );
    \axi_rdata_reg[1]\ : in STD_LOGIC;
    \axi_rdata_reg[31]\ : in STD_LOGIC;
    \axi_rdata_reg[5]\ : in STD_LOGIC;
    \axi_rdata_reg[6]\ : in STD_LOGIC;
    \axi_rdata_reg[7]\ : in STD_LOGIC;
    \axi_rdata_reg[13]\ : in STD_LOGIC;
    \axi_rdata_reg[14]\ : in STD_LOGIC;
    \axi_rdata_reg[15]\ : in STD_LOGIC;
    \axi_rdata_reg[22]\ : in STD_LOGIC;
    \axi_rdata_reg[23]\ : in STD_LOGIC;
    \axi_rdata_reg[24]\ : in STD_LOGIC;
    \axi_rdata_reg[25]\ : in STD_LOGIC;
    \axi_rdata_reg[26]\ : in STD_LOGIC;
    \axi_rdata_reg[27]\ : in STD_LOGIC;
    \axi_rdata_reg[28]\ : in STD_LOGIC;
    \axi_rdata_reg[29]\ : in STD_LOGIC;
    \axi_rdata_reg[30]\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_de_70_seqdetect_ip_0_0_seqdetect_core : entity is "seqdetect_core";
end design_de_70_seqdetect_ip_0_0_seqdetect_core;

architecture STRUCTURE of design_de_70_seqdetect_ip_0_0_seqdetect_core is
  signal SHIFT_LEFT : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \axi_rdata[0]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[0]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[10]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[11]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[12]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[16]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[17]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[18]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[19]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[20]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[21]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[2]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[3]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[4]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[8]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[9]_i_2_n_0\ : STD_LOGIC;
  signal core_window_dbg : STD_LOGIC_VECTOR ( 14 downto 0 );
  signal curr_state : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \curr_state[0]_i_1_n_0\ : STD_LOGIC;
  signal \curr_state[0]_i_3_n_0\ : STD_LOGIC;
  signal \curr_state[0]_i_4_n_0\ : STD_LOGIC;
  signal \curr_state[0]_i_5_n_0\ : STD_LOGIC;
  signal \curr_state[0]_i_6_n_0\ : STD_LOGIC;
  signal \curr_state[0]_i_7_n_0\ : STD_LOGIC;
  signal \curr_state[0]_i_8_n_0\ : STD_LOGIC;
  signal \curr_state[0]_i_9_n_0\ : STD_LOGIC;
  signal \curr_state[1]_i_1_n_0\ : STD_LOGIC;
  signal \curr_state[1]_i_2_n_0\ : STD_LOGIC;
  signal \curr_state[1]_i_3_n_0\ : STD_LOGIC;
  signal \curr_state[1]_i_4_n_0\ : STD_LOGIC;
  signal \curr_state[1]_i_6_n_0\ : STD_LOGIC;
  signal \curr_state[2]_i_1_n_0\ : STD_LOGIC;
  signal \curr_state_reg_n_0_[0]\ : STD_LOGIC;
  signal \curr_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \curr_state_reg_n_0_[2]\ : STD_LOGIC;
  signal data5 : STD_LOGIC_VECTOR ( 31 downto 15 );
  signal last_match_win : STD_LOGIC;
  signal last_match_win0 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \last_match_win[15]_i_10_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_11_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_12_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_13_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_14_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_15_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_16_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_17_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_18_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_19_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_20_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_3_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_4_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_5_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_6_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_7_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_8_n_0\ : STD_LOGIC;
  signal \last_match_win[15]_i_9_n_0\ : STD_LOGIC;
  signal mask_wide : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal \mask_wide_carry__0_i_5_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__0_i_6_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__0_i_7_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__0_i_8_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__0_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__0_n_1\ : STD_LOGIC;
  signal \mask_wide_carry__0_n_2\ : STD_LOGIC;
  signal \mask_wide_carry__0_n_3\ : STD_LOGIC;
  signal \mask_wide_carry__1_i_5_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__1_i_6_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__1_i_7_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__1_i_8_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__1_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__1_n_1\ : STD_LOGIC;
  signal \mask_wide_carry__1_n_2\ : STD_LOGIC;
  signal \mask_wide_carry__1_n_3\ : STD_LOGIC;
  signal \mask_wide_carry__2_i_3_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__2_i_4_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__2_i_5_n_0\ : STD_LOGIC;
  signal \mask_wide_carry__2_n_2\ : STD_LOGIC;
  signal \mask_wide_carry__2_n_3\ : STD_LOGIC;
  signal mask_wide_carry_i_3_n_0 : STD_LOGIC;
  signal mask_wide_carry_i_4_n_0 : STD_LOGIC;
  signal mask_wide_carry_i_5_n_0 : STD_LOGIC;
  signal mask_wide_carry_i_6_n_0 : STD_LOGIC;
  signal mask_wide_carry_i_7_n_0 : STD_LOGIC;
  signal mask_wide_carry_i_8_n_0 : STD_LOGIC;
  signal mask_wide_carry_i_9_n_0 : STD_LOGIC;
  signal mask_wide_carry_n_0 : STD_LOGIC;
  signal mask_wide_carry_n_1 : STD_LOGIC;
  signal mask_wide_carry_n_2 : STD_LOGIC;
  signal mask_wide_carry_n_3 : STD_LOGIC;
  signal match_cnt : STD_LOGIC;
  signal \match_cnt[0]_i_2_n_0\ : STD_LOGIC;
  signal match_cnt_reg : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \match_cnt_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \match_cnt_reg[0]_i_1_n_1\ : STD_LOGIC;
  signal \match_cnt_reg[0]_i_1_n_2\ : STD_LOGIC;
  signal \match_cnt_reg[0]_i_1_n_3\ : STD_LOGIC;
  signal \match_cnt_reg[0]_i_1_n_4\ : STD_LOGIC;
  signal \match_cnt_reg[0]_i_1_n_5\ : STD_LOGIC;
  signal \match_cnt_reg[0]_i_1_n_6\ : STD_LOGIC;
  signal \match_cnt_reg[0]_i_1_n_7\ : STD_LOGIC;
  signal \match_cnt_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \match_cnt_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \match_cnt_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \match_cnt_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \match_cnt_reg[12]_i_1_n_4\ : STD_LOGIC;
  signal \match_cnt_reg[12]_i_1_n_5\ : STD_LOGIC;
  signal \match_cnt_reg[12]_i_1_n_6\ : STD_LOGIC;
  signal \match_cnt_reg[12]_i_1_n_7\ : STD_LOGIC;
  signal \match_cnt_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \match_cnt_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \match_cnt_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \match_cnt_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \match_cnt_reg[16]_i_1_n_4\ : STD_LOGIC;
  signal \match_cnt_reg[16]_i_1_n_5\ : STD_LOGIC;
  signal \match_cnt_reg[16]_i_1_n_6\ : STD_LOGIC;
  signal \match_cnt_reg[16]_i_1_n_7\ : STD_LOGIC;
  signal \match_cnt_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \match_cnt_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \match_cnt_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \match_cnt_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \match_cnt_reg[20]_i_1_n_4\ : STD_LOGIC;
  signal \match_cnt_reg[20]_i_1_n_5\ : STD_LOGIC;
  signal \match_cnt_reg[20]_i_1_n_6\ : STD_LOGIC;
  signal \match_cnt_reg[20]_i_1_n_7\ : STD_LOGIC;
  signal \match_cnt_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \match_cnt_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \match_cnt_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \match_cnt_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \match_cnt_reg[24]_i_1_n_4\ : STD_LOGIC;
  signal \match_cnt_reg[24]_i_1_n_5\ : STD_LOGIC;
  signal \match_cnt_reg[24]_i_1_n_6\ : STD_LOGIC;
  signal \match_cnt_reg[24]_i_1_n_7\ : STD_LOGIC;
  signal \match_cnt_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \match_cnt_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \match_cnt_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \match_cnt_reg[28]_i_1_n_4\ : STD_LOGIC;
  signal \match_cnt_reg[28]_i_1_n_5\ : STD_LOGIC;
  signal \match_cnt_reg[28]_i_1_n_6\ : STD_LOGIC;
  signal \match_cnt_reg[28]_i_1_n_7\ : STD_LOGIC;
  signal \match_cnt_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \match_cnt_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \match_cnt_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \match_cnt_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \match_cnt_reg[4]_i_1_n_4\ : STD_LOGIC;
  signal \match_cnt_reg[4]_i_1_n_5\ : STD_LOGIC;
  signal \match_cnt_reg[4]_i_1_n_6\ : STD_LOGIC;
  signal \match_cnt_reg[4]_i_1_n_7\ : STD_LOGIC;
  signal \match_cnt_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \match_cnt_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \match_cnt_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \match_cnt_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \match_cnt_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \match_cnt_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \match_cnt_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \match_cnt_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal match_found_i_1_n_0 : STD_LOGIC;
  signal match_found_i_2_n_0 : STD_LOGIC;
  signal \^match_led\ : STD_LOGIC;
  signal next_state : STD_LOGIC_VECTOR ( 2 to 2 );
  signal next_window : STD_LOGIC_VECTOR ( 0 to 0 );
  signal prev_clr_match : STD_LOGIC;
  signal prev_soft_clear : STD_LOGIC;
  signal prev_start_stream : STD_LOGIC;
  signal pulse_soft_clear : STD_LOGIC;
  signal rem_bits : STD_LOGIC;
  signal \rem_bits[0]_i_1_n_0\ : STD_LOGIC;
  signal \rem_bits[1]_i_1_n_0\ : STD_LOGIC;
  signal \rem_bits[2]_i_1_n_0\ : STD_LOGIC;
  signal \rem_bits[3]_i_1_n_0\ : STD_LOGIC;
  signal \rem_bits[4]_i_1_n_0\ : STD_LOGIC;
  signal \rem_bits[4]_i_2_n_0\ : STD_LOGIC;
  signal \rem_bits[5]_i_1_n_0\ : STD_LOGIC;
  signal \rem_bits[5]_i_3_n_0\ : STD_LOGIC;
  signal \rem_bits[5]_i_4_n_0\ : STD_LOGIC;
  signal \rem_bits_reg_n_0_[0]\ : STD_LOGIC;
  signal \rem_bits_reg_n_0_[1]\ : STD_LOGIC;
  signal \rem_bits_reg_n_0_[2]\ : STD_LOGIC;
  signal \rem_bits_reg_n_0_[3]\ : STD_LOGIC;
  signal \rem_bits_reg_n_0_[4]\ : STD_LOGIC;
  signal \rem_bits_reg_n_0_[5]\ : STD_LOGIC;
  signal stream_buf : STD_LOGIC;
  signal \stream_buf[31]_i_3_n_0\ : STD_LOGIC;
  signal \stream_buf[31]_i_4_n_0\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[0]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[10]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[11]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[12]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[13]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[14]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[15]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[16]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[17]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[18]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[19]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[1]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[20]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[21]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[22]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[23]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[24]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[25]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[26]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[27]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[28]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[29]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[2]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[30]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[31]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[3]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[4]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[5]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[6]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[7]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[8]\ : STD_LOGIC;
  signal \stream_buf_reg_n_0_[9]\ : STD_LOGIC;
  signal tx_idx : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \tx_idx[1]_i_1_n_0\ : STD_LOGIC;
  signal \tx_idx[2]_i_2_n_0\ : STD_LOGIC;
  signal \tx_idx[4]_i_1_n_0\ : STD_LOGIC;
  signal \tx_idx[4]_i_3_n_0\ : STD_LOGIC;
  signal \tx_idx[4]_i_4_n_0\ : STD_LOGIC;
  signal \tx_idx[4]_i_5_n_0\ : STD_LOGIC;
  signal \tx_idx[4]_i_6_n_0\ : STD_LOGIC;
  signal tx_idx_reg : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal valid_bit_cnt : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \valid_bit_cnt[0]_i_2_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[0]_i_3_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[1]_i_2_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[1]_i_3_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[2]_i_2_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[2]_i_3_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[3]_i_2_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[3]_i_3_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[3]_i_4_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[3]_i_5_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[3]_i_6_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[3]_i_7_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[3]_i_8_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[4]_i_10_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[4]_i_3_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[4]_i_4_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[4]_i_5_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[4]_i_6_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[4]_i_7_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[4]_i_8_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt[4]_i_9_n_0\ : STD_LOGIC;
  signal \valid_bit_cnt__0\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal window_reg : STD_LOGIC;
  signal \window_reg[0]_i_10_n_0\ : STD_LOGIC;
  signal \window_reg[0]_i_11_n_0\ : STD_LOGIC;
  signal \window_reg[0]_i_12_n_0\ : STD_LOGIC;
  signal \window_reg[0]_i_13_n_0\ : STD_LOGIC;
  signal \window_reg[0]_i_6_n_0\ : STD_LOGIC;
  signal \window_reg[0]_i_7_n_0\ : STD_LOGIC;
  signal \window_reg[0]_i_8_n_0\ : STD_LOGIC;
  signal \window_reg[0]_i_9_n_0\ : STD_LOGIC;
  signal \window_reg_reg[0]_i_2_n_0\ : STD_LOGIC;
  signal \window_reg_reg[0]_i_3_n_0\ : STD_LOGIC;
  signal \window_reg_reg[0]_i_4_n_0\ : STD_LOGIC;
  signal \window_reg_reg[0]_i_5_n_0\ : STD_LOGIC;
  signal \NLW_mask_wide_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_mask_wide_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_match_cnt_reg[28]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \axi_rdata[0]_i_3\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \axi_rdata[2]_i_3\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \curr_state[0]_i_2\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \curr_state[0]_i_4\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \curr_state[0]_i_6\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \curr_state[0]_i_8\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \curr_state[0]_i_9\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \curr_state[1]_i_5\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \curr_state[2]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \last_match_win[13]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \last_match_win[15]_i_10\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \last_match_win[15]_i_11\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \last_match_win[15]_i_13\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \last_match_win[15]_i_3\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \last_match_win[15]_i_5\ : label is "soft_lutpair2";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of mask_wide_carry : label is 35;
  attribute ADDER_THRESHOLD of \mask_wide_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \mask_wide_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \mask_wide_carry__2\ : label is 35;
  attribute ADDER_THRESHOLD of \match_cnt_reg[0]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \match_cnt_reg[12]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \match_cnt_reg[16]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \match_cnt_reg[20]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \match_cnt_reg[24]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \match_cnt_reg[28]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \match_cnt_reg[4]_i_1\ : label is 11;
  attribute ADDER_THRESHOLD of \match_cnt_reg[8]_i_1\ : label is 11;
  attribute SOFT_HLUTNM of match_found_i_2 : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \tx_idx[2]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \tx_idx[3]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \tx_idx[4]_i_5\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \tx_idx[4]_i_6\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \valid_bit_cnt[0]_i_2\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \valid_bit_cnt[0]_i_3\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \valid_bit_cnt[1]_i_3\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \valid_bit_cnt[2]_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \valid_bit_cnt[3]_i_2\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \valid_bit_cnt[3]_i_5\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \valid_bit_cnt[3]_i_7\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \valid_bit_cnt[3]_i_8\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \valid_bit_cnt[4]_i_10\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \valid_bit_cnt[4]_i_9\ : label is "soft_lutpair11";
begin
  SR(0) <= \^sr\(0);
  match_led <= \^match_led\;
axi_awready_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => s00_axi_aresetn,
      O => \^sr\(0)
    );
\axi_rdata[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFE2FF0000E200"
    )
        port map (
      I0 => match_cnt_reg(0),
      I1 => sel0(0),
      I2 => core_window_dbg(0),
      I3 => sel0(2),
      I4 => sel0(1),
      I5 => \axi_rdata[0]_i_2_n_0\,
      O => D(0)
    );
\axi_rdata[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000CC00F0F0CCAA"
    )
        port map (
      I0 => Q(0),
      I1 => \axi_rdata_reg[21]\(0),
      I2 => \axi_rdata[0]_i_3_n_0\,
      I3 => sel0(0),
      I4 => sel0(1),
      I5 => sel0(2),
      O => \axi_rdata[0]_i_2_n_0\
    );
\axi_rdata[0]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F20"
    )
        port map (
      I0 => \curr_state_reg_n_0_[0]\,
      I1 => \curr_state_reg_n_0_[2]\,
      I2 => sel0(0),
      I3 => \stream_buf_reg[31]_0\(0),
      O => \axi_rdata[0]_i_3_n_0\
    );
\axi_rdata[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[10]_i_2_n_0\,
      I1 => match_cnt_reg(10),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => core_window_dbg(10),
      O => D(10)
    );
\axi_rdata[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => valid_bit_cnt(2),
      I1 => \stream_buf_reg[31]_0\(10),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(10),
      I4 => sel0(0),
      I5 => Q(8),
      O => \axi_rdata[10]_i_2_n_0\
    );
\axi_rdata[11]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[11]_i_2_n_0\,
      I1 => match_cnt_reg(11),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => core_window_dbg(11),
      O => D(11)
    );
\axi_rdata[11]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => valid_bit_cnt(3),
      I1 => \stream_buf_reg[31]_0\(11),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(11),
      I4 => sel0(0),
      I5 => Q(9),
      O => \axi_rdata[11]_i_2_n_0\
    );
\axi_rdata[12]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[12]_i_2_n_0\,
      I1 => match_cnt_reg(12),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => core_window_dbg(12),
      O => D(12)
    );
\axi_rdata[12]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => valid_bit_cnt(4),
      I1 => \stream_buf_reg[31]_0\(12),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(12),
      I4 => sel0(0),
      I5 => Q(10),
      O => \axi_rdata[12]_i_2_n_0\
    );
\axi_rdata[13]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0C080008"
    )
        port map (
      I0 => match_cnt_reg(13),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => sel0(0),
      I4 => core_window_dbg(13),
      I5 => \axi_rdata_reg[13]\,
      O => D(13)
    );
\axi_rdata[14]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAFAAAEAAAAAAAEA"
    )
        port map (
      I0 => \axi_rdata_reg[14]\,
      I1 => match_cnt_reg(14),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => core_window_dbg(14),
      O => D(14)
    );
\axi_rdata[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0C080008"
    )
        port map (
      I0 => match_cnt_reg(15),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => sel0(0),
      I4 => data5(15),
      I5 => \axi_rdata_reg[15]\,
      O => D(15)
    );
\axi_rdata[16]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[16]_i_2_n_0\,
      I1 => match_cnt_reg(16),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => data5(16),
      O => D(16)
    );
\axi_rdata[16]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rem_bits_reg_n_0_[0]\,
      I1 => \stream_buf_reg[31]_0\(16),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(16),
      I4 => sel0(0),
      I5 => Q(12),
      O => \axi_rdata[16]_i_2_n_0\
    );
\axi_rdata[17]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[17]_i_2_n_0\,
      I1 => match_cnt_reg(17),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => data5(17),
      O => D(17)
    );
\axi_rdata[17]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rem_bits_reg_n_0_[1]\,
      I1 => \stream_buf_reg[31]_0\(17),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(17),
      I4 => sel0(0),
      I5 => Q(13),
      O => \axi_rdata[17]_i_2_n_0\
    );
\axi_rdata[18]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[18]_i_2_n_0\,
      I1 => match_cnt_reg(18),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => data5(18),
      O => D(18)
    );
\axi_rdata[18]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rem_bits_reg_n_0_[2]\,
      I1 => \stream_buf_reg[31]_0\(18),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(18),
      I4 => sel0(0),
      I5 => Q(14),
      O => \axi_rdata[18]_i_2_n_0\
    );
\axi_rdata[19]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[19]_i_2_n_0\,
      I1 => match_cnt_reg(19),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => data5(19),
      O => D(19)
    );
\axi_rdata[19]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rem_bits_reg_n_0_[3]\,
      I1 => \stream_buf_reg[31]_0\(19),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(19),
      I4 => sel0(0),
      I5 => Q(15),
      O => \axi_rdata[19]_i_2_n_0\
    );
\axi_rdata[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0C080008"
    )
        port map (
      I0 => match_cnt_reg(1),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => sel0(0),
      I4 => core_window_dbg(1),
      I5 => \axi_rdata[1]_i_2_n_0\,
      O => D(1)
    );
\axi_rdata[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000005DFF5D55"
    )
        port map (
      I0 => sel0(1),
      I1 => \curr_state_reg_n_0_[1]\,
      I2 => \curr_state_reg_n_0_[2]\,
      I3 => sel0(0),
      I4 => \stream_buf_reg[31]_0\(1),
      I5 => \axi_rdata_reg[1]\,
      O => \axi_rdata[1]_i_2_n_0\
    );
\axi_rdata[20]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[20]_i_2_n_0\,
      I1 => match_cnt_reg(20),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => data5(20),
      O => D(20)
    );
\axi_rdata[20]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rem_bits_reg_n_0_[4]\,
      I1 => \stream_buf_reg[31]_0\(20),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => sel0(0),
      I5 => Q(16),
      O => \axi_rdata[20]_i_2_n_0\
    );
\axi_rdata[21]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[21]_i_2_n_0\,
      I1 => match_cnt_reg(21),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => data5(21),
      O => D(21)
    );
\axi_rdata[21]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \rem_bits_reg_n_0_[5]\,
      I1 => \stream_buf_reg[31]_0\(21),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(21),
      I4 => sel0(0),
      I5 => Q(17),
      O => \axi_rdata[21]_i_2_n_0\
    );
\axi_rdata[22]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAFAAAEAAAAAAAEA"
    )
        port map (
      I0 => \axi_rdata_reg[22]\,
      I1 => match_cnt_reg(22),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => data5(22),
      O => D(22)
    );
\axi_rdata[23]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0C080008"
    )
        port map (
      I0 => match_cnt_reg(23),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => sel0(0),
      I4 => data5(23),
      I5 => \axi_rdata_reg[23]\,
      O => D(23)
    );
\axi_rdata[24]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0C080008"
    )
        port map (
      I0 => match_cnt_reg(24),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => sel0(0),
      I4 => data5(24),
      I5 => \axi_rdata_reg[24]\,
      O => D(24)
    );
\axi_rdata[25]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAFAAAEAAAAAAAEA"
    )
        port map (
      I0 => \axi_rdata_reg[25]\,
      I1 => match_cnt_reg(25),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => data5(25),
      O => D(25)
    );
\axi_rdata[26]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAFAAAEAAAAAAAEA"
    )
        port map (
      I0 => \axi_rdata_reg[26]\,
      I1 => match_cnt_reg(26),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => data5(26),
      O => D(26)
    );
\axi_rdata[27]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAFAAAEAAAAAAAEA"
    )
        port map (
      I0 => \axi_rdata_reg[27]\,
      I1 => match_cnt_reg(27),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => data5(27),
      O => D(27)
    );
\axi_rdata[28]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0C080008"
    )
        port map (
      I0 => match_cnt_reg(28),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => sel0(0),
      I4 => data5(28),
      I5 => \axi_rdata_reg[28]\,
      O => D(28)
    );
\axi_rdata[29]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0C080008"
    )
        port map (
      I0 => match_cnt_reg(29),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => sel0(0),
      I4 => data5(29),
      I5 => \axi_rdata_reg[29]\,
      O => D(29)
    );
\axi_rdata[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"320232020000FFFF"
    )
        port map (
      I0 => match_cnt_reg(2),
      I1 => sel0(1),
      I2 => sel0(0),
      I3 => core_window_dbg(2),
      I4 => \axi_rdata[2]_i_2_n_0\,
      I5 => sel0(2),
      O => D(2)
    );
\axi_rdata[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C0C0CFCF505F505F"
    )
        port map (
      I0 => \stream_buf_reg[31]_0\(2),
      I1 => \axi_rdata[2]_i_3_n_0\,
      I2 => sel0(1),
      I3 => Q(2),
      I4 => \axi_rdata_reg[21]\(2),
      I5 => sel0(0),
      O => \axi_rdata[2]_i_2_n_0\
    );
\axi_rdata[2]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FB"
    )
        port map (
      I0 => \curr_state_reg_n_0_[0]\,
      I1 => \curr_state_reg_n_0_[2]\,
      I2 => \curr_state_reg_n_0_[1]\,
      O => \axi_rdata[2]_i_3_n_0\
    );
\axi_rdata[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAFAAAEAAAAAAAEA"
    )
        port map (
      I0 => \axi_rdata_reg[30]\,
      I1 => match_cnt_reg(30),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => data5(30),
      O => D(30)
    );
\axi_rdata[31]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0C080008"
    )
        port map (
      I0 => match_cnt_reg(31),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => sel0(0),
      I4 => data5(31),
      I5 => \axi_rdata_reg[31]\,
      O => D(31)
    );
\axi_rdata[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0FCF00C00FAF00A0"
    )
        port map (
      I0 => match_cnt_reg(3),
      I1 => core_window_dbg(3),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => \axi_rdata[3]_i_2_n_0\,
      I5 => sel0(0),
      O => D(3)
    );
\axi_rdata[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \curr_state[1]_i_3_n_0\,
      I1 => \stream_buf_reg[31]_0\(3),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(3),
      I4 => sel0(0),
      I5 => Q(3),
      O => \axi_rdata[3]_i_2_n_0\
    );
\axi_rdata[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[4]_i_2_n_0\,
      I1 => match_cnt_reg(4),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => core_window_dbg(4),
      O => D(4)
    );
\axi_rdata[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \^match_led\,
      I1 => \stream_buf_reg[31]_0\(4),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(4),
      I4 => sel0(0),
      I5 => Q(4),
      O => \axi_rdata[4]_i_2_n_0\
    );
\axi_rdata[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAFAAAEAAAAAAAEA"
    )
        port map (
      I0 => \axi_rdata_reg[5]\,
      I1 => match_cnt_reg(5),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => core_window_dbg(5),
      O => D(5)
    );
\axi_rdata[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0C080008"
    )
        port map (
      I0 => match_cnt_reg(6),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => sel0(0),
      I4 => core_window_dbg(6),
      I5 => \axi_rdata_reg[6]\,
      O => D(6)
    );
\axi_rdata[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF0C080008"
    )
        port map (
      I0 => match_cnt_reg(7),
      I1 => sel0(2),
      I2 => sel0(1),
      I3 => sel0(0),
      I4 => core_window_dbg(7),
      I5 => \axi_rdata_reg[7]\,
      O => D(7)
    );
\axi_rdata[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[8]_i_2_n_0\,
      I1 => match_cnt_reg(8),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => core_window_dbg(8),
      O => D(8)
    );
\axi_rdata[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => valid_bit_cnt(0),
      I1 => \stream_buf_reg[31]_0\(8),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(8),
      I4 => sel0(0),
      I5 => Q(6),
      O => \axi_rdata[8]_i_2_n_0\
    );
\axi_rdata[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0AFA0ACA0A0A0ACA"
    )
        port map (
      I0 => \axi_rdata[9]_i_2_n_0\,
      I1 => match_cnt_reg(9),
      I2 => sel0(2),
      I3 => sel0(1),
      I4 => sel0(0),
      I5 => core_window_dbg(9),
      O => D(9)
    );
\axi_rdata[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => valid_bit_cnt(1),
      I1 => \stream_buf_reg[31]_0\(9),
      I2 => sel0(1),
      I3 => \axi_rdata_reg[21]\(9),
      I4 => sel0(0),
      I5 => Q(7),
      O => \axi_rdata[9]_i_2_n_0\
    );
\curr_state[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000EFEFEFEE"
    )
        port map (
      I0 => pulse_soft_clear,
      I1 => \curr_state[0]_i_3_n_0\,
      I2 => \curr_state[0]_i_4_n_0\,
      I3 => \curr_state[0]_i_5_n_0\,
      I4 => \curr_state[0]_i_6_n_0\,
      I5 => \curr_state[0]_i_7_n_0\,
      O => \curr_state[0]_i_1_n_0\
    );
\curr_state[0]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(1),
      I1 => prev_soft_clear,
      O => pulse_soft_clear
    );
\curr_state[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000002F0000"
    )
        port map (
      I0 => Q(5),
      I1 => prev_clr_match,
      I2 => Q(3),
      I3 => \curr_state_reg_n_0_[1]\,
      I4 => \curr_state_reg_n_0_[2]\,
      I5 => \curr_state_reg_n_0_[0]\,
      O => \curr_state[0]_i_3_n_0\
    );
\curr_state[0]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \curr_state_reg_n_0_[2]\,
      I1 => \stream_buf[31]_i_3_n_0\,
      O => \curr_state[0]_i_4_n_0\
    );
\curr_state[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFF0001"
    )
        port map (
      I0 => \last_match_win[15]_i_6_n_0\,
      I1 => \curr_state[0]_i_8_n_0\,
      I2 => \last_match_win[15]_i_4_n_0\,
      I3 => \last_match_win[15]_i_3_n_0\,
      I4 => \curr_state[1]_i_4_n_0\,
      I5 => \curr_state_reg_n_0_[0]\,
      O => \curr_state[0]_i_5_n_0\
    );
\curr_state[0]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5D55"
    )
        port map (
      I0 => \curr_state_reg_n_0_[1]\,
      I1 => \curr_state[1]_i_6_n_0\,
      I2 => Q(3),
      I3 => \curr_state_reg_n_0_[0]\,
      O => \curr_state[0]_i_6_n_0\
    );
\curr_state[0]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => Q(0),
      I1 => s00_axi_aresetn,
      O => \curr_state[0]_i_7_n_0\
    );
\curr_state[0]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"44444044"
    )
        port map (
      I0 => valid_bit_cnt(4),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \valid_bit_cnt[4]_i_7_n_0\,
      I3 => \valid_bit_cnt[3]_i_3_n_0\,
      I4 => \curr_state[0]_i_9_n_0\,
      O => \curr_state[0]_i_8_n_0\
    );
\curr_state[0]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0FDD"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(19),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => valid_bit_cnt(3),
      I3 => \valid_bit_cnt[4]_i_6_n_0\,
      O => \curr_state[0]_i_9_n_0\
    );
\curr_state[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AABABABA"
    )
        port map (
      I0 => \curr_state[1]_i_2_n_0\,
      I1 => \curr_state_reg_n_0_[0]\,
      I2 => \curr_state[1]_i_3_n_0\,
      I3 => \curr_state[1]_i_4_n_0\,
      I4 => \valid_bit_cnt[4]_i_3_n_0\,
      I5 => curr_state(1),
      O => \curr_state[1]_i_1_n_0\
    );
\curr_state[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1111111115111111"
    )
        port map (
      I0 => \curr_state_reg_n_0_[2]\,
      I1 => \stream_buf[31]_i_3_n_0\,
      I2 => \curr_state[1]_i_6_n_0\,
      I3 => \curr_state_reg_n_0_[1]\,
      I4 => \curr_state_reg_n_0_[0]\,
      I5 => Q(3),
      O => \curr_state[1]_i_2_n_0\
    );
\curr_state[1]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \curr_state_reg_n_0_[1]\,
      I1 => \curr_state_reg_n_0_[2]\,
      O => \curr_state[1]_i_3_n_0\
    );
\curr_state[1]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \rem_bits_reg_n_0_[2]\,
      I1 => \rem_bits_reg_n_0_[1]\,
      I2 => \rem_bits_reg_n_0_[3]\,
      I3 => \rem_bits_reg_n_0_[4]\,
      I4 => \rem_bits_reg_n_0_[5]\,
      O => \curr_state[1]_i_4_n_0\
    );
\curr_state[1]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4FFF"
    )
        port map (
      I0 => prev_soft_clear,
      I1 => Q(1),
      I2 => s00_axi_aresetn,
      I3 => Q(0),
      O => curr_state(1)
    );
\curr_state[1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \rem_bits_reg_n_0_[0]\,
      I1 => \rem_bits_reg_n_0_[1]\,
      I2 => \rem_bits_reg_n_0_[2]\,
      I3 => \rem_bits_reg_n_0_[3]\,
      I4 => \rem_bits_reg_n_0_[4]\,
      I5 => \rem_bits_reg_n_0_[5]\,
      O => \curr_state[1]_i_6_n_0\
    );
\curr_state[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80800080"
    )
        port map (
      I0 => next_state(2),
      I1 => Q(0),
      I2 => s00_axi_aresetn,
      I3 => Q(1),
      I4 => prev_soft_clear,
      O => \curr_state[2]_i_1_n_0\
    );
\curr_state[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2400200024002400"
    )
        port map (
      I0 => \curr_state_reg_n_0_[0]\,
      I1 => \curr_state_reg_n_0_[2]\,
      I2 => \curr_state_reg_n_0_[1]\,
      I3 => Q(3),
      I4 => prev_clr_match,
      I5 => Q(5),
      O => next_state(2)
    );
\curr_state_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \curr_state[0]_i_1_n_0\,
      Q => \curr_state_reg_n_0_[0]\,
      R => '0'
    );
\curr_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \curr_state[1]_i_1_n_0\,
      Q => \curr_state_reg_n_0_[1]\,
      R => '0'
    );
\curr_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \curr_state[2]_i_1_n_0\,
      Q => \curr_state_reg_n_0_[2]\,
      R => '0'
    );
\last_match_win[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAAA8"
    )
        port map (
      I0 => next_window(0),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(17),
      I3 => \axi_rdata_reg[21]\(16),
      I4 => \axi_rdata_reg[21]\(18),
      I5 => \axi_rdata_reg[21]\(19),
      O => last_match_win0(0)
    );
\last_match_win[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(9),
      I1 => mask_wide(10),
      O => last_match_win0(10)
    );
\last_match_win[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(10),
      I1 => mask_wide(11),
      O => last_match_win0(11)
    );
\last_match_win[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(11),
      I1 => mask_wide(12),
      O => last_match_win0(12)
    );
\last_match_win[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(12),
      I1 => mask_wide(13),
      O => last_match_win0(13)
    );
\last_match_win[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(13),
      I1 => mask_wide(14),
      O => last_match_win0(14)
    );
\last_match_win[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000002020002"
    )
        port map (
      I0 => window_reg,
      I1 => \last_match_win[15]_i_3_n_0\,
      I2 => \last_match_win[15]_i_4_n_0\,
      I3 => \last_match_win[15]_i_5_n_0\,
      I4 => \valid_bit_cnt[4]_i_4_n_0\,
      I5 => \last_match_win[15]_i_6_n_0\,
      O => last_match_win
    );
\last_match_win[15]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"28AA"
    )
        port map (
      I0 => \valid_bit_cnt[3]_i_3_n_0\,
      I1 => valid_bit_cnt(0),
      I2 => \valid_bit_cnt[0]_i_2_n_0\,
      I3 => \valid_bit_cnt[4]_i_6_n_0\,
      O => \last_match_win[15]_i_10_n_0\
    );
\last_match_win[15]_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CCA533A5"
    )
        port map (
      I0 => \valid_bit_cnt[1]_i_3_n_0\,
      I1 => valid_bit_cnt(1),
      I2 => \valid_bit_cnt[0]_i_2_n_0\,
      I3 => \valid_bit_cnt[4]_i_6_n_0\,
      I4 => valid_bit_cnt(0),
      O => \last_match_win[15]_i_11_n_0\
    );
\last_match_win[15]_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0D00020000000000"
    )
        port map (
      I0 => \valid_bit_cnt[4]_i_6_n_0\,
      I1 => valid_bit_cnt(2),
      I2 => \axi_rdata_reg[21]\(20),
      I3 => \axi_rdata_reg[21]\(18),
      I4 => \valid_bit_cnt[3]_i_8_n_0\,
      I5 => \valid_bit_cnt[3]_i_3_n_0\,
      O => \last_match_win[15]_i_12_n_0\
    );
\last_match_win[15]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BEAA"
    )
        port map (
      I0 => SHIFT_LEFT(0),
      I1 => core_window_dbg(12),
      I2 => \axi_rdata_reg[21]\(13),
      I3 => mask_wide(13),
      O => \last_match_win[15]_i_13_n_0\
    );
\last_match_win[15]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"60FFFF6060606060"
    )
        port map (
      I0 => core_window_dbg(3),
      I1 => \axi_rdata_reg[21]\(4),
      I2 => mask_wide(4),
      I3 => core_window_dbg(11),
      I4 => \axi_rdata_reg[21]\(12),
      I5 => mask_wide(12),
      O => \last_match_win[15]_i_14_n_0\
    );
\last_match_win[15]_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"60FFFF6060606060"
    )
        port map (
      I0 => core_window_dbg(2),
      I1 => \axi_rdata_reg[21]\(3),
      I2 => mask_wide(3),
      I3 => core_window_dbg(8),
      I4 => \axi_rdata_reg[21]\(9),
      I5 => mask_wide(9),
      O => \last_match_win[15]_i_15_n_0\
    );
\last_match_win[15]_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"60FFFF6060606060"
    )
        port map (
      I0 => core_window_dbg(9),
      I1 => \axi_rdata_reg[21]\(10),
      I2 => mask_wide(10),
      I3 => core_window_dbg(14),
      I4 => \axi_rdata_reg[21]\(15),
      I5 => mask_wide(15),
      O => \last_match_win[15]_i_16_n_0\
    );
\last_match_win[15]_i_17\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"60FFFF6060606060"
    )
        port map (
      I0 => core_window_dbg(7),
      I1 => \axi_rdata_reg[21]\(8),
      I2 => mask_wide(8),
      I3 => core_window_dbg(6),
      I4 => \axi_rdata_reg[21]\(7),
      I5 => mask_wide(7),
      O => \last_match_win[15]_i_17_n_0\
    );
\last_match_win[15]_i_18\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"60FFFF6060606060"
    )
        port map (
      I0 => core_window_dbg(0),
      I1 => \axi_rdata_reg[21]\(1),
      I2 => mask_wide(1),
      I3 => core_window_dbg(1),
      I4 => \axi_rdata_reg[21]\(2),
      I5 => mask_wide(2),
      O => \last_match_win[15]_i_18_n_0\
    );
\last_match_win[15]_i_19\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"60FFFF6060606060"
    )
        port map (
      I0 => core_window_dbg(5),
      I1 => \axi_rdata_reg[21]\(6),
      I2 => mask_wide(6),
      I3 => core_window_dbg(10),
      I4 => \axi_rdata_reg[21]\(11),
      I5 => mask_wide(11),
      O => \last_match_win[15]_i_19_n_0\
    );
\last_match_win[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(14),
      I1 => mask_wide(15),
      O => last_match_win0(15)
    );
\last_match_win[15]_i_20\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"60FFFF6060606060"
    )
        port map (
      I0 => core_window_dbg(13),
      I1 => \axi_rdata_reg[21]\(14),
      I2 => mask_wide(14),
      I3 => core_window_dbg(4),
      I4 => \axi_rdata_reg[21]\(5),
      I5 => mask_wide(5),
      O => \last_match_win[15]_i_20_n_0\
    );
\last_match_win[15]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"00D0"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(18),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \valid_bit_cnt[3]_i_3_n_0\,
      I3 => \valid_bit_cnt[2]_i_3_n_0\,
      O => \last_match_win[15]_i_3_n_0\
    );
\last_match_win[15]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFEFFFFFE"
    )
        port map (
      I0 => \last_match_win[15]_i_7_n_0\,
      I1 => \last_match_win[15]_i_8_n_0\,
      I2 => \last_match_win[15]_i_9_n_0\,
      I3 => \axi_rdata_reg[21]\(0),
      I4 => next_window(0),
      I5 => \last_match_win[15]_i_10_n_0\,
      O => \last_match_win[15]_i_4_n_0\
    );
\last_match_win[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(20),
      I1 => valid_bit_cnt(4),
      O => \last_match_win[15]_i_5_n_0\
    );
\last_match_win[15]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF4400F400"
    )
        port map (
      I0 => \valid_bit_cnt[3]_i_4_n_0\,
      I1 => \valid_bit_cnt[3]_i_2_n_0\,
      I2 => \valid_bit_cnt[1]_i_3_n_0\,
      I3 => \valid_bit_cnt[3]_i_3_n_0\,
      I4 => \last_match_win[15]_i_11_n_0\,
      I5 => \last_match_win[15]_i_12_n_0\,
      O => \last_match_win[15]_i_6_n_0\
    );
\last_match_win[15]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4405110500000000"
    )
        port map (
      I0 => \valid_bit_cnt[1]_i_3_n_0\,
      I1 => valid_bit_cnt(1),
      I2 => \valid_bit_cnt[0]_i_2_n_0\,
      I3 => \valid_bit_cnt[4]_i_6_n_0\,
      I4 => valid_bit_cnt(0),
      I5 => \valid_bit_cnt[3]_i_3_n_0\,
      O => \last_match_win[15]_i_7_n_0\
    );
\last_match_win[15]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \last_match_win[15]_i_13_n_0\,
      I1 => \last_match_win[15]_i_14_n_0\,
      I2 => \last_match_win[15]_i_15_n_0\,
      I3 => \last_match_win[15]_i_16_n_0\,
      O => \last_match_win[15]_i_8_n_0\
    );
\last_match_win[15]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \last_match_win[15]_i_17_n_0\,
      I1 => \last_match_win[15]_i_18_n_0\,
      I2 => \last_match_win[15]_i_19_n_0\,
      I3 => \last_match_win[15]_i_20_n_0\,
      O => \last_match_win[15]_i_9_n_0\
    );
\last_match_win[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(0),
      I1 => mask_wide(1),
      O => last_match_win0(1)
    );
\last_match_win[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(1),
      I1 => mask_wide(2),
      O => last_match_win0(2)
    );
\last_match_win[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(2),
      I1 => mask_wide(3),
      O => last_match_win0(3)
    );
\last_match_win[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(3),
      I1 => mask_wide(4),
      O => last_match_win0(4)
    );
\last_match_win[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(4),
      I1 => mask_wide(5),
      O => last_match_win0(5)
    );
\last_match_win[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(5),
      I1 => mask_wide(6),
      O => last_match_win0(6)
    );
\last_match_win[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(6),
      I1 => mask_wide(7),
      O => last_match_win0(7)
    );
\last_match_win[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(7),
      I1 => mask_wide(8),
      O => last_match_win0(8)
    );
\last_match_win[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => core_window_dbg(8),
      I1 => mask_wide(9),
      O => last_match_win0(9)
    );
\last_match_win_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(0),
      Q => data5(16),
      R => match_cnt
    );
\last_match_win_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(10),
      Q => data5(26),
      R => match_cnt
    );
\last_match_win_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(11),
      Q => data5(27),
      R => match_cnt
    );
\last_match_win_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(12),
      Q => data5(28),
      R => match_cnt
    );
\last_match_win_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(13),
      Q => data5(29),
      R => match_cnt
    );
\last_match_win_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(14),
      Q => data5(30),
      R => match_cnt
    );
\last_match_win_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(15),
      Q => data5(31),
      R => match_cnt
    );
\last_match_win_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(1),
      Q => data5(17),
      R => match_cnt
    );
\last_match_win_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(2),
      Q => data5(18),
      R => match_cnt
    );
\last_match_win_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(3),
      Q => data5(19),
      R => match_cnt
    );
\last_match_win_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(4),
      Q => data5(20),
      R => match_cnt
    );
\last_match_win_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(5),
      Q => data5(21),
      R => match_cnt
    );
\last_match_win_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(6),
      Q => data5(22),
      R => match_cnt
    );
\last_match_win_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(7),
      Q => data5(23),
      R => match_cnt
    );
\last_match_win_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(8),
      Q => data5(24),
      R => match_cnt
    );
\last_match_win_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => last_match_win0(9),
      Q => data5(25),
      R => match_cnt
    );
mask_wide_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => mask_wide_carry_n_0,
      CO(2) => mask_wide_carry_n_1,
      CO(1) => mask_wide_carry_n_2,
      CO(0) => mask_wide_carry_n_3,
      CYINIT => SHIFT_LEFT(0),
      DI(3) => SHIFT_LEFT(4),
      DI(2) => mask_wide_carry_i_3_n_0,
      DI(1) => mask_wide_carry_i_4_n_0,
      DI(0) => mask_wide_carry_i_5_n_0,
      O(3 downto 0) => mask_wide(4 downto 1),
      S(3) => mask_wide_carry_i_6_n_0,
      S(2) => mask_wide_carry_i_7_n_0,
      S(1) => mask_wide_carry_i_8_n_0,
      S(0) => mask_wide_carry_i_9_n_0
    );
\mask_wide_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => mask_wide_carry_n_0,
      CO(3) => \mask_wide_carry__0_n_0\,
      CO(2) => \mask_wide_carry__0_n_1\,
      CO(1) => \mask_wide_carry__0_n_2\,
      CO(0) => \mask_wide_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => SHIFT_LEFT(8 downto 5),
      O(3 downto 0) => mask_wide(8 downto 5),
      S(3) => \mask_wide_carry__0_i_5_n_0\,
      S(2) => \mask_wide_carry__0_i_6_n_0\,
      S(1) => \mask_wide_carry__0_i_7_n_0\,
      S(0) => \mask_wide_carry__0_i_8_n_0\
    );
\mask_wide_carry__0_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(16),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(18),
      O => SHIFT_LEFT(8)
    );
\mask_wide_carry__0_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(16),
      I2 => \axi_rdata_reg[21]\(18),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(19),
      O => SHIFT_LEFT(7)
    );
\mask_wide_carry__0_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000040"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(16),
      I1 => \axi_rdata_reg[21]\(17),
      I2 => \axi_rdata_reg[21]\(18),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(19),
      O => SHIFT_LEFT(6)
    );
\mask_wide_carry__0_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000040"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(16),
      I2 => \axi_rdata_reg[21]\(18),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(19),
      O => SHIFT_LEFT(5)
    );
\mask_wide_carry__0_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFEF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(18),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(16),
      I4 => \axi_rdata_reg[21]\(17),
      O => \mask_wide_carry__0_i_5_n_0\
    );
\mask_wide_carry__0_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EFFFFFFF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(19),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(18),
      I3 => \axi_rdata_reg[21]\(16),
      I4 => \axi_rdata_reg[21]\(17),
      O => \mask_wide_carry__0_i_6_n_0\
    );
\mask_wide_carry__0_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEFFF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(19),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(18),
      I3 => \axi_rdata_reg[21]\(17),
      I4 => \axi_rdata_reg[21]\(16),
      O => \mask_wide_carry__0_i_7_n_0\
    );
\mask_wide_carry__0_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEFFF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(19),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(18),
      I3 => \axi_rdata_reg[21]\(16),
      I4 => \axi_rdata_reg[21]\(17),
      O => \mask_wide_carry__0_i_8_n_0\
    );
\mask_wide_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \mask_wide_carry__0_n_0\,
      CO(3) => \mask_wide_carry__1_n_0\,
      CO(2) => \mask_wide_carry__1_n_1\,
      CO(1) => \mask_wide_carry__1_n_2\,
      CO(0) => \mask_wide_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => SHIFT_LEFT(12 downto 9),
      O(3 downto 0) => mask_wide(12 downto 9),
      S(3) => \mask_wide_carry__1_i_5_n_0\,
      S(2) => \mask_wide_carry__1_i_6_n_0\,
      S(1) => \mask_wide_carry__1_i_7_n_0\,
      S(0) => \mask_wide_carry__1_i_8_n_0\
    );
\mask_wide_carry__1_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00100000"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(16),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(18),
      O => SHIFT_LEFT(12)
    );
\mask_wide_carry__1_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(16),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(18),
      O => SHIFT_LEFT(11)
    );
\mask_wide_carry__1_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000040"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(16),
      I1 => \axi_rdata_reg[21]\(17),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(18),
      O => SHIFT_LEFT(10)
    );
\mask_wide_carry__1_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000040"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(16),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(18),
      O => SHIFT_LEFT(9)
    );
\mask_wide_carry__1_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFDF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(18),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(16),
      I4 => \axi_rdata_reg[21]\(17),
      O => \mask_wide_carry__1_i_5_n_0\
    );
\mask_wide_carry__1_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EFFFFFFF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(18),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(16),
      I4 => \axi_rdata_reg[21]\(17),
      O => \mask_wide_carry__1_i_6_n_0\
    );
\mask_wide_carry__1_i_7\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEFFF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(18),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(17),
      I4 => \axi_rdata_reg[21]\(16),
      O => \mask_wide_carry__1_i_7_n_0\
    );
\mask_wide_carry__1_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEFFF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(18),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(16),
      I4 => \axi_rdata_reg[21]\(17),
      O => \mask_wide_carry__1_i_8_n_0\
    );
\mask_wide_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \mask_wide_carry__1_n_0\,
      CO(3 downto 2) => \NLW_mask_wide_carry__2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \mask_wide_carry__2_n_2\,
      CO(0) => \mask_wide_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 2) => B"00",
      DI(1 downto 0) => SHIFT_LEFT(14 downto 13),
      O(3) => \NLW_mask_wide_carry__2_O_UNCONNECTED\(3),
      O(2 downto 0) => mask_wide(15 downto 13),
      S(3) => '0',
      S(2) => \mask_wide_carry__2_i_3_n_0\,
      S(1) => \mask_wide_carry__2_i_4_n_0\,
      S(0) => \mask_wide_carry__2_i_5_n_0\
    );
\mask_wide_carry__2_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00400000"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(16),
      I1 => \axi_rdata_reg[21]\(17),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(18),
      O => SHIFT_LEFT(14)
    );
\mask_wide_carry__2_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00400000"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(18),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(16),
      O => SHIFT_LEFT(13)
    );
\mask_wide_carry__2_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF7FFFFF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(18),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(16),
      O => \mask_wide_carry__2_i_3_n_0\
    );
\mask_wide_carry__2_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFDFFF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(18),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(17),
      I4 => \axi_rdata_reg[21]\(16),
      O => \mask_wide_carry__2_i_4_n_0\
    );
\mask_wide_carry__2_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFDFFF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(16),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(18),
      I4 => \axi_rdata_reg[21]\(17),
      O => \mask_wide_carry__2_i_5_n_0\
    );
mask_wide_carry_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(19),
      I1 => \axi_rdata_reg[21]\(18),
      I2 => \axi_rdata_reg[21]\(16),
      I3 => \axi_rdata_reg[21]\(17),
      I4 => \axi_rdata_reg[21]\(20),
      O => SHIFT_LEFT(0)
    );
mask_wide_carry_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000010"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(16),
      I2 => \axi_rdata_reg[21]\(18),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(19),
      O => SHIFT_LEFT(4)
    );
mask_wide_carry_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(18),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(16),
      O => mask_wide_carry_i_3_n_0
    );
mask_wide_carry_i_4: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00010000"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(16),
      I1 => \axi_rdata_reg[21]\(18),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(17),
      O => mask_wide_carry_i_4_n_0
    );
mask_wide_carry_i_5: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00010000"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(18),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(16),
      O => mask_wide_carry_i_5_n_0
    );
mask_wide_carry_i_6: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFEF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(19),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(18),
      I3 => \axi_rdata_reg[21]\(16),
      I4 => \axi_rdata_reg[21]\(17),
      O => mask_wide_carry_i_6_n_0
    );
mask_wide_carry_i_7: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFDFFFF"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(16),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(18),
      I4 => \axi_rdata_reg[21]\(17),
      O => mask_wide_carry_i_7_n_0
    );
mask_wide_carry_i_8: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFD"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(17),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(18),
      I4 => \axi_rdata_reg[21]\(16),
      O => mask_wide_carry_i_8_n_0
    );
mask_wide_carry_i_9: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFD"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(16),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => \axi_rdata_reg[21]\(18),
      I4 => \axi_rdata_reg[21]\(17),
      O => mask_wide_carry_i_9_n_0
    );
\match_cnt[0]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => match_cnt_reg(0),
      O => \match_cnt[0]_i_2_n_0\
    );
\match_cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[0]_i_1_n_7\,
      Q => match_cnt_reg(0),
      R => match_cnt
    );
\match_cnt_reg[0]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \match_cnt_reg[0]_i_1_n_0\,
      CO(2) => \match_cnt_reg[0]_i_1_n_1\,
      CO(1) => \match_cnt_reg[0]_i_1_n_2\,
      CO(0) => \match_cnt_reg[0]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0001",
      O(3) => \match_cnt_reg[0]_i_1_n_4\,
      O(2) => \match_cnt_reg[0]_i_1_n_5\,
      O(1) => \match_cnt_reg[0]_i_1_n_6\,
      O(0) => \match_cnt_reg[0]_i_1_n_7\,
      S(3 downto 1) => match_cnt_reg(3 downto 1),
      S(0) => \match_cnt[0]_i_2_n_0\
    );
\match_cnt_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[8]_i_1_n_5\,
      Q => match_cnt_reg(10),
      R => match_cnt
    );
\match_cnt_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[8]_i_1_n_4\,
      Q => match_cnt_reg(11),
      R => match_cnt
    );
\match_cnt_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[12]_i_1_n_7\,
      Q => match_cnt_reg(12),
      R => match_cnt
    );
\match_cnt_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \match_cnt_reg[8]_i_1_n_0\,
      CO(3) => \match_cnt_reg[12]_i_1_n_0\,
      CO(2) => \match_cnt_reg[12]_i_1_n_1\,
      CO(1) => \match_cnt_reg[12]_i_1_n_2\,
      CO(0) => \match_cnt_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \match_cnt_reg[12]_i_1_n_4\,
      O(2) => \match_cnt_reg[12]_i_1_n_5\,
      O(1) => \match_cnt_reg[12]_i_1_n_6\,
      O(0) => \match_cnt_reg[12]_i_1_n_7\,
      S(3 downto 0) => match_cnt_reg(15 downto 12)
    );
\match_cnt_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[12]_i_1_n_6\,
      Q => match_cnt_reg(13),
      R => match_cnt
    );
\match_cnt_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[12]_i_1_n_5\,
      Q => match_cnt_reg(14),
      R => match_cnt
    );
\match_cnt_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[12]_i_1_n_4\,
      Q => match_cnt_reg(15),
      R => match_cnt
    );
\match_cnt_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[16]_i_1_n_7\,
      Q => match_cnt_reg(16),
      R => match_cnt
    );
\match_cnt_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \match_cnt_reg[12]_i_1_n_0\,
      CO(3) => \match_cnt_reg[16]_i_1_n_0\,
      CO(2) => \match_cnt_reg[16]_i_1_n_1\,
      CO(1) => \match_cnt_reg[16]_i_1_n_2\,
      CO(0) => \match_cnt_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \match_cnt_reg[16]_i_1_n_4\,
      O(2) => \match_cnt_reg[16]_i_1_n_5\,
      O(1) => \match_cnt_reg[16]_i_1_n_6\,
      O(0) => \match_cnt_reg[16]_i_1_n_7\,
      S(3 downto 0) => match_cnt_reg(19 downto 16)
    );
\match_cnt_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[16]_i_1_n_6\,
      Q => match_cnt_reg(17),
      R => match_cnt
    );
\match_cnt_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[16]_i_1_n_5\,
      Q => match_cnt_reg(18),
      R => match_cnt
    );
\match_cnt_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[16]_i_1_n_4\,
      Q => match_cnt_reg(19),
      R => match_cnt
    );
\match_cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[0]_i_1_n_6\,
      Q => match_cnt_reg(1),
      R => match_cnt
    );
\match_cnt_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[20]_i_1_n_7\,
      Q => match_cnt_reg(20),
      R => match_cnt
    );
\match_cnt_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \match_cnt_reg[16]_i_1_n_0\,
      CO(3) => \match_cnt_reg[20]_i_1_n_0\,
      CO(2) => \match_cnt_reg[20]_i_1_n_1\,
      CO(1) => \match_cnt_reg[20]_i_1_n_2\,
      CO(0) => \match_cnt_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \match_cnt_reg[20]_i_1_n_4\,
      O(2) => \match_cnt_reg[20]_i_1_n_5\,
      O(1) => \match_cnt_reg[20]_i_1_n_6\,
      O(0) => \match_cnt_reg[20]_i_1_n_7\,
      S(3 downto 0) => match_cnt_reg(23 downto 20)
    );
\match_cnt_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[20]_i_1_n_6\,
      Q => match_cnt_reg(21),
      R => match_cnt
    );
\match_cnt_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[20]_i_1_n_5\,
      Q => match_cnt_reg(22),
      R => match_cnt
    );
\match_cnt_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[20]_i_1_n_4\,
      Q => match_cnt_reg(23),
      R => match_cnt
    );
\match_cnt_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[24]_i_1_n_7\,
      Q => match_cnt_reg(24),
      R => match_cnt
    );
\match_cnt_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \match_cnt_reg[20]_i_1_n_0\,
      CO(3) => \match_cnt_reg[24]_i_1_n_0\,
      CO(2) => \match_cnt_reg[24]_i_1_n_1\,
      CO(1) => \match_cnt_reg[24]_i_1_n_2\,
      CO(0) => \match_cnt_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \match_cnt_reg[24]_i_1_n_4\,
      O(2) => \match_cnt_reg[24]_i_1_n_5\,
      O(1) => \match_cnt_reg[24]_i_1_n_6\,
      O(0) => \match_cnt_reg[24]_i_1_n_7\,
      S(3 downto 0) => match_cnt_reg(27 downto 24)
    );
\match_cnt_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[24]_i_1_n_6\,
      Q => match_cnt_reg(25),
      R => match_cnt
    );
\match_cnt_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[24]_i_1_n_5\,
      Q => match_cnt_reg(26),
      R => match_cnt
    );
\match_cnt_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[24]_i_1_n_4\,
      Q => match_cnt_reg(27),
      R => match_cnt
    );
\match_cnt_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[28]_i_1_n_7\,
      Q => match_cnt_reg(28),
      R => match_cnt
    );
\match_cnt_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \match_cnt_reg[24]_i_1_n_0\,
      CO(3) => \NLW_match_cnt_reg[28]_i_1_CO_UNCONNECTED\(3),
      CO(2) => \match_cnt_reg[28]_i_1_n_1\,
      CO(1) => \match_cnt_reg[28]_i_1_n_2\,
      CO(0) => \match_cnt_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \match_cnt_reg[28]_i_1_n_4\,
      O(2) => \match_cnt_reg[28]_i_1_n_5\,
      O(1) => \match_cnt_reg[28]_i_1_n_6\,
      O(0) => \match_cnt_reg[28]_i_1_n_7\,
      S(3 downto 0) => match_cnt_reg(31 downto 28)
    );
\match_cnt_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[28]_i_1_n_6\,
      Q => match_cnt_reg(29),
      R => match_cnt
    );
\match_cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[0]_i_1_n_5\,
      Q => match_cnt_reg(2),
      R => match_cnt
    );
\match_cnt_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[28]_i_1_n_5\,
      Q => match_cnt_reg(30),
      R => match_cnt
    );
\match_cnt_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[28]_i_1_n_4\,
      Q => match_cnt_reg(31),
      R => match_cnt
    );
\match_cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[0]_i_1_n_4\,
      Q => match_cnt_reg(3),
      R => match_cnt
    );
\match_cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[4]_i_1_n_7\,
      Q => match_cnt_reg(4),
      R => match_cnt
    );
\match_cnt_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \match_cnt_reg[0]_i_1_n_0\,
      CO(3) => \match_cnt_reg[4]_i_1_n_0\,
      CO(2) => \match_cnt_reg[4]_i_1_n_1\,
      CO(1) => \match_cnt_reg[4]_i_1_n_2\,
      CO(0) => \match_cnt_reg[4]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \match_cnt_reg[4]_i_1_n_4\,
      O(2) => \match_cnt_reg[4]_i_1_n_5\,
      O(1) => \match_cnt_reg[4]_i_1_n_6\,
      O(0) => \match_cnt_reg[4]_i_1_n_7\,
      S(3 downto 0) => match_cnt_reg(7 downto 4)
    );
\match_cnt_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[4]_i_1_n_6\,
      Q => match_cnt_reg(5),
      R => match_cnt
    );
\match_cnt_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[4]_i_1_n_5\,
      Q => match_cnt_reg(6),
      R => match_cnt
    );
\match_cnt_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[4]_i_1_n_4\,
      Q => match_cnt_reg(7),
      R => match_cnt
    );
\match_cnt_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[8]_i_1_n_7\,
      Q => match_cnt_reg(8),
      R => match_cnt
    );
\match_cnt_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \match_cnt_reg[4]_i_1_n_0\,
      CO(3) => \match_cnt_reg[8]_i_1_n_0\,
      CO(2) => \match_cnt_reg[8]_i_1_n_1\,
      CO(1) => \match_cnt_reg[8]_i_1_n_2\,
      CO(0) => \match_cnt_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \match_cnt_reg[8]_i_1_n_4\,
      O(2) => \match_cnt_reg[8]_i_1_n_5\,
      O(1) => \match_cnt_reg[8]_i_1_n_6\,
      O(0) => \match_cnt_reg[8]_i_1_n_7\,
      S(3 downto 0) => match_cnt_reg(11 downto 8)
    );
\match_cnt_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => last_match_win,
      D => \match_cnt_reg[8]_i_1_n_6\,
      Q => match_cnt_reg(9),
      R => match_cnt
    );
match_found_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF00DF00FF000000"
    )
        port map (
      I0 => Q(0),
      I1 => prev_clr_match,
      I2 => Q(5),
      I3 => match_found_i_2_n_0,
      I4 => last_match_win,
      I5 => \^match_led\,
      O => match_found_i_1_n_0
    );
match_found_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => s00_axi_aresetn,
      I1 => prev_soft_clear,
      I2 => Q(1),
      O => match_found_i_2_n_0
    );
match_found_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => match_found_i_1_n_0,
      Q => \^match_led\,
      R => '0'
    );
prev_clr_match_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => Q(5),
      Q => prev_clr_match,
      R => \^sr\(0)
    );
prev_soft_clear_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => Q(1),
      Q => prev_soft_clear,
      R => \^sr\(0)
    );
prev_start_stream_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => Q(4),
      Q => prev_start_stream,
      R => \^sr\(0)
    );
\rem_bits[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"202F"
    )
        port map (
      I0 => Q(6),
      I1 => \rem_bits[4]_i_2_n_0\,
      I2 => stream_buf,
      I3 => \rem_bits_reg_n_0_[0]\,
      O => \rem_bits[0]_i_1_n_0\
    );
\rem_bits[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2F20202F"
    )
        port map (
      I0 => Q(7),
      I1 => \rem_bits[4]_i_2_n_0\,
      I2 => stream_buf,
      I3 => \rem_bits_reg_n_0_[0]\,
      I4 => \rem_bits_reg_n_0_[1]\,
      O => \rem_bits[1]_i_1_n_0\
    );
\rem_bits[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2F202F202F20202F"
    )
        port map (
      I0 => Q(8),
      I1 => \rem_bits[4]_i_2_n_0\,
      I2 => stream_buf,
      I3 => \rem_bits_reg_n_0_[2]\,
      I4 => \rem_bits_reg_n_0_[1]\,
      I5 => \rem_bits_reg_n_0_[0]\,
      O => \rem_bits[2]_i_1_n_0\
    );
\rem_bits[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"202F2F20"
    )
        port map (
      I0 => Q(9),
      I1 => Q(11),
      I2 => stream_buf,
      I3 => \rem_bits_reg_n_0_[3]\,
      I4 => \rem_bits[5]_i_4_n_0\,
      O => \rem_bits[3]_i_1_n_0\
    );
\rem_bits[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2F20202F2F202F20"
    )
        port map (
      I0 => Q(10),
      I1 => \rem_bits[4]_i_2_n_0\,
      I2 => stream_buf,
      I3 => \rem_bits_reg_n_0_[4]\,
      I4 => \rem_bits_reg_n_0_[3]\,
      I5 => \rem_bits[5]_i_4_n_0\,
      O => \rem_bits[4]_i_1_n_0\
    );
\rem_bits[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAAA8"
    )
        port map (
      I0 => Q(11),
      I1 => Q(9),
      I2 => Q(10),
      I3 => Q(8),
      I4 => Q(6),
      I5 => Q(7),
      O => \rem_bits[4]_i_2_n_0\
    );
\rem_bits[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"75555555FFFFFFFF"
    )
        port map (
      I0 => Q(0),
      I1 => \curr_state_reg_n_0_[2]\,
      I2 => \curr_state_reg_n_0_[1]\,
      I3 => \curr_state_reg_n_0_[0]\,
      I4 => Q(3),
      I5 => match_found_i_2_n_0,
      O => \rem_bits[5]_i_1_n_0\
    );
\rem_bits[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => window_reg,
      I1 => stream_buf,
      O => rem_bits
    );
\rem_bits[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B8B8B88BB8B8B8B8"
    )
        port map (
      I0 => Q(11),
      I1 => stream_buf,
      I2 => \rem_bits_reg_n_0_[5]\,
      I3 => \rem_bits_reg_n_0_[3]\,
      I4 => \rem_bits_reg_n_0_[4]\,
      I5 => \rem_bits[5]_i_4_n_0\,
      O => \rem_bits[5]_i_3_n_0\
    );
\rem_bits[5]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \rem_bits_reg_n_0_[2]\,
      I1 => \rem_bits_reg_n_0_[1]\,
      I2 => \rem_bits_reg_n_0_[0]\,
      O => \rem_bits[5]_i_4_n_0\
    );
\rem_bits_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => rem_bits,
      D => \rem_bits[0]_i_1_n_0\,
      Q => \rem_bits_reg_n_0_[0]\,
      R => \rem_bits[5]_i_1_n_0\
    );
\rem_bits_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => rem_bits,
      D => \rem_bits[1]_i_1_n_0\,
      Q => \rem_bits_reg_n_0_[1]\,
      R => \rem_bits[5]_i_1_n_0\
    );
\rem_bits_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => rem_bits,
      D => \rem_bits[2]_i_1_n_0\,
      Q => \rem_bits_reg_n_0_[2]\,
      R => \rem_bits[5]_i_1_n_0\
    );
\rem_bits_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => rem_bits,
      D => \rem_bits[3]_i_1_n_0\,
      Q => \rem_bits_reg_n_0_[3]\,
      R => \rem_bits[5]_i_1_n_0\
    );
\rem_bits_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => rem_bits,
      D => \rem_bits[4]_i_1_n_0\,
      Q => \rem_bits_reg_n_0_[4]\,
      R => \rem_bits[5]_i_1_n_0\
    );
\rem_bits_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => rem_bits,
      D => \rem_bits[5]_i_3_n_0\,
      Q => \rem_bits_reg_n_0_[5]\,
      R => \rem_bits[5]_i_1_n_0\
    );
\stream_buf[31]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"2F"
    )
        port map (
      I0 => Q(1),
      I1 => prev_soft_clear,
      I2 => s00_axi_aresetn,
      O => match_cnt
    );
\stream_buf[31]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"11010000"
    )
        port map (
      I0 => \curr_state_reg_n_0_[2]\,
      I1 => \stream_buf[31]_i_3_n_0\,
      I2 => Q(1),
      I3 => prev_soft_clear,
      I4 => Q(0),
      O => stream_buf
    );
\stream_buf[31]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFEF"
    )
        port map (
      I0 => \stream_buf[31]_i_4_n_0\,
      I1 => \curr_state_reg_n_0_[1]\,
      I2 => Q(4),
      I3 => prev_start_stream,
      I4 => SHIFT_LEFT(0),
      O => \stream_buf[31]_i_3_n_0\
    );
\stream_buf[31]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => Q(7),
      I1 => Q(6),
      I2 => Q(8),
      I3 => Q(10),
      I4 => Q(9),
      I5 => Q(11),
      O => \stream_buf[31]_i_4_n_0\
    );
\stream_buf_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(0),
      Q => \stream_buf_reg_n_0_[0]\,
      R => match_cnt
    );
\stream_buf_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(10),
      Q => \stream_buf_reg_n_0_[10]\,
      R => match_cnt
    );
\stream_buf_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(11),
      Q => \stream_buf_reg_n_0_[11]\,
      R => match_cnt
    );
\stream_buf_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(12),
      Q => \stream_buf_reg_n_0_[12]\,
      R => match_cnt
    );
\stream_buf_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(13),
      Q => \stream_buf_reg_n_0_[13]\,
      R => match_cnt
    );
\stream_buf_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(14),
      Q => \stream_buf_reg_n_0_[14]\,
      R => match_cnt
    );
\stream_buf_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(15),
      Q => \stream_buf_reg_n_0_[15]\,
      R => match_cnt
    );
\stream_buf_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(16),
      Q => \stream_buf_reg_n_0_[16]\,
      R => match_cnt
    );
\stream_buf_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(17),
      Q => \stream_buf_reg_n_0_[17]\,
      R => match_cnt
    );
\stream_buf_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(18),
      Q => \stream_buf_reg_n_0_[18]\,
      R => match_cnt
    );
\stream_buf_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(19),
      Q => \stream_buf_reg_n_0_[19]\,
      R => match_cnt
    );
\stream_buf_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(1),
      Q => \stream_buf_reg_n_0_[1]\,
      R => match_cnt
    );
\stream_buf_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(20),
      Q => \stream_buf_reg_n_0_[20]\,
      R => match_cnt
    );
\stream_buf_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(21),
      Q => \stream_buf_reg_n_0_[21]\,
      R => match_cnt
    );
\stream_buf_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(22),
      Q => \stream_buf_reg_n_0_[22]\,
      R => match_cnt
    );
\stream_buf_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(23),
      Q => \stream_buf_reg_n_0_[23]\,
      R => match_cnt
    );
\stream_buf_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(24),
      Q => \stream_buf_reg_n_0_[24]\,
      R => match_cnt
    );
\stream_buf_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(25),
      Q => \stream_buf_reg_n_0_[25]\,
      R => match_cnt
    );
\stream_buf_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(26),
      Q => \stream_buf_reg_n_0_[26]\,
      R => match_cnt
    );
\stream_buf_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(27),
      Q => \stream_buf_reg_n_0_[27]\,
      R => match_cnt
    );
\stream_buf_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(28),
      Q => \stream_buf_reg_n_0_[28]\,
      R => match_cnt
    );
\stream_buf_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(29),
      Q => \stream_buf_reg_n_0_[29]\,
      R => match_cnt
    );
\stream_buf_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(2),
      Q => \stream_buf_reg_n_0_[2]\,
      R => match_cnt
    );
\stream_buf_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(30),
      Q => \stream_buf_reg_n_0_[30]\,
      R => match_cnt
    );
\stream_buf_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(31),
      Q => \stream_buf_reg_n_0_[31]\,
      R => match_cnt
    );
\stream_buf_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(3),
      Q => \stream_buf_reg_n_0_[3]\,
      R => match_cnt
    );
\stream_buf_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(4),
      Q => \stream_buf_reg_n_0_[4]\,
      R => match_cnt
    );
\stream_buf_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(5),
      Q => \stream_buf_reg_n_0_[5]\,
      R => match_cnt
    );
\stream_buf_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(6),
      Q => \stream_buf_reg_n_0_[6]\,
      R => match_cnt
    );
\stream_buf_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(7),
      Q => \stream_buf_reg_n_0_[7]\,
      R => match_cnt
    );
\stream_buf_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(8),
      Q => \stream_buf_reg_n_0_[8]\,
      R => match_cnt
    );
\stream_buf_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => stream_buf,
      D => \stream_buf_reg[31]_0\(9),
      Q => \stream_buf_reg_n_0_[9]\,
      R => match_cnt
    );
\tx_idx[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D1DD"
    )
        port map (
      I0 => tx_idx_reg(0),
      I1 => stream_buf,
      I2 => \rem_bits[4]_i_2_n_0\,
      I3 => Q(6),
      O => tx_idx(0)
    );
\tx_idx[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFA5CCA5FFA533A5"
    )
        port map (
      I0 => tx_idx_reg(1),
      I1 => Q(7),
      I2 => tx_idx_reg(0),
      I3 => stream_buf,
      I4 => \rem_bits[4]_i_2_n_0\,
      I5 => Q(6),
      O => \tx_idx[1]_i_1_n_0\
    );
\tx_idx[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D1DD2E22"
    )
        port map (
      I0 => tx_idx_reg(2),
      I1 => stream_buf,
      I2 => \rem_bits[4]_i_2_n_0\,
      I3 => Q(8),
      I4 => \tx_idx[2]_i_2_n_0\,
      O => tx_idx(2)
    );
\tx_idx[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF050005FF053305"
    )
        port map (
      I0 => tx_idx_reg(1),
      I1 => Q(7),
      I2 => tx_idx_reg(0),
      I3 => stream_buf,
      I4 => \rem_bits[4]_i_2_n_0\,
      I5 => Q(6),
      O => \tx_idx[2]_i_2_n_0\
    );
\tx_idx[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D1DD2E22"
    )
        port map (
      I0 => tx_idx_reg(3),
      I1 => stream_buf,
      I2 => Q(11),
      I3 => Q(9),
      I4 => \tx_idx[4]_i_6_n_0\,
      O => tx_idx(3)
    );
\tx_idx[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"44F4FFFF"
    )
        port map (
      I0 => \tx_idx[4]_i_3_n_0\,
      I1 => window_reg,
      I2 => Q(1),
      I3 => prev_soft_clear,
      I4 => s00_axi_aresetn,
      O => \tx_idx[4]_i_1_n_0\
    );
\tx_idx[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C3AAC355CCAACCAA"
    )
        port map (
      I0 => tx_idx_reg(4),
      I1 => \tx_idx[4]_i_4_n_0\,
      I2 => \tx_idx[4]_i_5_n_0\,
      I3 => stream_buf,
      I4 => tx_idx_reg(3),
      I5 => \tx_idx[4]_i_6_n_0\,
      O => tx_idx(4)
    );
\tx_idx[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFEFF"
    )
        port map (
      I0 => tx_idx_reg(2),
      I1 => tx_idx_reg(1),
      I2 => tx_idx_reg(4),
      I3 => Q(0),
      I4 => tx_idx_reg(0),
      I5 => tx_idx_reg(3),
      O => \tx_idx[4]_i_3_n_0\
    );
\tx_idx[4]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(10),
      I1 => Q(11),
      O => \tx_idx[4]_i_4_n_0\
    );
\tx_idx[4]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(9),
      I1 => Q(11),
      O => \tx_idx[4]_i_5_n_0\
    );
\tx_idx[4]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A202A2A2"
    )
        port map (
      I0 => \tx_idx[2]_i_2_n_0\,
      I1 => tx_idx_reg(2),
      I2 => stream_buf,
      I3 => \rem_bits[4]_i_2_n_0\,
      I4 => Q(8),
      O => \tx_idx[4]_i_6_n_0\
    );
\tx_idx_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => rem_bits,
      D => tx_idx(0),
      Q => tx_idx_reg(0),
      R => \tx_idx[4]_i_1_n_0\
    );
\tx_idx_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => rem_bits,
      D => \tx_idx[1]_i_1_n_0\,
      Q => tx_idx_reg(1),
      R => \tx_idx[4]_i_1_n_0\
    );
\tx_idx_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => rem_bits,
      D => tx_idx(2),
      Q => tx_idx_reg(2),
      R => \tx_idx[4]_i_1_n_0\
    );
\tx_idx_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => rem_bits,
      D => tx_idx(3),
      Q => tx_idx_reg(3),
      R => \tx_idx[4]_i_1_n_0\
    );
\tx_idx_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => rem_bits,
      D => tx_idx(4),
      Q => tx_idx_reg(4),
      R => \tx_idx[4]_i_1_n_0\
    );
\valid_bit_cnt[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CC0C000C08080808"
    )
        port map (
      I0 => Q(2),
      I1 => match_found_i_2_n_0,
      I2 => \valid_bit_cnt[0]_i_2_n_0\,
      I3 => \valid_bit_cnt[3]_i_3_n_0\,
      I4 => \valid_bit_cnt[0]_i_3_n_0\,
      I5 => \valid_bit_cnt[4]_i_3_n_0\,
      O => \valid_bit_cnt__0\(0)
    );
\valid_bit_cnt[0]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(20),
      I1 => \axi_rdata_reg[21]\(16),
      O => \valid_bit_cnt[0]_i_2_n_0\
    );
\valid_bit_cnt[0]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"74"
    )
        port map (
      I0 => valid_bit_cnt(0),
      I1 => \valid_bit_cnt[4]_i_6_n_0\,
      I2 => \valid_bit_cnt[0]_i_2_n_0\,
      O => \valid_bit_cnt[0]_i_3_n_0\
    );
\valid_bit_cnt[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"444400C0"
    )
        port map (
      I0 => \valid_bit_cnt[1]_i_2_n_0\,
      I1 => match_found_i_2_n_0,
      I2 => Q(2),
      I3 => \valid_bit_cnt[1]_i_3_n_0\,
      I4 => \valid_bit_cnt[4]_i_3_n_0\,
      O => \valid_bit_cnt__0\(1)
    );
\valid_bit_cnt[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AC5CFFFFA3530000"
    )
        port map (
      I0 => valid_bit_cnt(1),
      I1 => \valid_bit_cnt[0]_i_2_n_0\,
      I2 => \valid_bit_cnt[4]_i_6_n_0\,
      I3 => valid_bit_cnt(0),
      I4 => \valid_bit_cnt[3]_i_3_n_0\,
      I5 => \valid_bit_cnt[1]_i_3_n_0\,
      O => \valid_bit_cnt[1]_i_2_n_0\
    );
\valid_bit_cnt[1]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(20),
      I1 => \axi_rdata_reg[21]\(17),
      O => \valid_bit_cnt[1]_i_3_n_0\
    );
\valid_bit_cnt[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FF0020002000"
    )
        port map (
      I0 => Q(2),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(18),
      I3 => match_found_i_2_n_0,
      I4 => \valid_bit_cnt[2]_i_2_n_0\,
      I5 => \valid_bit_cnt[4]_i_3_n_0\,
      O => \valid_bit_cnt__0\(2)
    );
\valid_bit_cnt[2]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B8BB"
    )
        port map (
      I0 => \valid_bit_cnt[2]_i_3_n_0\,
      I1 => \valid_bit_cnt[3]_i_3_n_0\,
      I2 => \axi_rdata_reg[21]\(20),
      I3 => \axi_rdata_reg[21]\(18),
      O => \valid_bit_cnt[2]_i_2_n_0\
    );
\valid_bit_cnt[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5A5533335A553C3C"
    )
        port map (
      I0 => valid_bit_cnt(2),
      I1 => \valid_bit_cnt[4]_i_5_n_0\,
      I2 => \valid_bit_cnt[0]_i_3_n_0\,
      I3 => valid_bit_cnt(1),
      I4 => \valid_bit_cnt[4]_i_6_n_0\,
      I5 => \valid_bit_cnt[1]_i_3_n_0\,
      O => \valid_bit_cnt[2]_i_3_n_0\
    );
\valid_bit_cnt[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"C8C0C8000800C800"
    )
        port map (
      I0 => Q(2),
      I1 => match_found_i_2_n_0,
      I2 => \valid_bit_cnt[4]_i_3_n_0\,
      I3 => \valid_bit_cnt[3]_i_2_n_0\,
      I4 => \valid_bit_cnt[3]_i_3_n_0\,
      I5 => \valid_bit_cnt[3]_i_4_n_0\,
      O => \valid_bit_cnt__0\(3)
    );
\valid_bit_cnt[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(19),
      I1 => \axi_rdata_reg[21]\(20),
      O => \valid_bit_cnt[3]_i_2_n_0\
    );
\valid_bit_cnt[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAABAABAAAAAAAA"
    )
        port map (
      I0 => \valid_bit_cnt[3]_i_5_n_0\,
      I1 => \valid_bit_cnt[3]_i_6_n_0\,
      I2 => valid_bit_cnt(3),
      I3 => \valid_bit_cnt[3]_i_2_n_0\,
      I4 => \valid_bit_cnt[3]_i_7_n_0\,
      I5 => \valid_bit_cnt[4]_i_6_n_0\,
      O => \valid_bit_cnt[3]_i_3_n_0\
    );
\valid_bit_cnt[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5F77A0775F88A088"
    )
        port map (
      I0 => \valid_bit_cnt[3]_i_8_n_0\,
      I1 => \valid_bit_cnt[4]_i_5_n_0\,
      I2 => valid_bit_cnt(2),
      I3 => \valid_bit_cnt[4]_i_6_n_0\,
      I4 => valid_bit_cnt(3),
      I5 => \valid_bit_cnt[3]_i_2_n_0\,
      O => \valid_bit_cnt[3]_i_4_n_0\
    );
\valid_bit_cnt[3]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4454"
    )
        port map (
      I0 => valid_bit_cnt(4),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(19),
      I3 => valid_bit_cnt(3),
      O => \valid_bit_cnt[3]_i_5_n_0\
    );
\valid_bit_cnt[3]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBB0BBB0BBB0B000"
    )
        port map (
      I0 => valid_bit_cnt(2),
      I1 => \valid_bit_cnt[4]_i_5_n_0\,
      I2 => \valid_bit_cnt[1]_i_3_n_0\,
      I3 => valid_bit_cnt(1),
      I4 => \valid_bit_cnt[0]_i_2_n_0\,
      I5 => valid_bit_cnt(0),
      O => \valid_bit_cnt[3]_i_6_n_0\
    );
\valid_bit_cnt[3]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8A"
    )
        port map (
      I0 => valid_bit_cnt(2),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => \axi_rdata_reg[21]\(18),
      O => \valid_bit_cnt[3]_i_7_n_0\
    );
\valid_bit_cnt[3]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CC050005"
    )
        port map (
      I0 => \valid_bit_cnt[1]_i_3_n_0\,
      I1 => valid_bit_cnt(1),
      I2 => \valid_bit_cnt[0]_i_2_n_0\,
      I3 => \valid_bit_cnt[4]_i_6_n_0\,
      I4 => valid_bit_cnt(0),
      O => \valid_bit_cnt[3]_i_8_n_0\
    );
\valid_bit_cnt[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AEFF"
    )
        port map (
      I0 => window_reg,
      I1 => Q(1),
      I2 => prev_soft_clear,
      I3 => s00_axi_aresetn,
      O => \valid_bit_cnt[4]_i_1_n_0\
    );
\valid_bit_cnt[4]_i_10\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(20),
      I1 => \axi_rdata_reg[21]\(18),
      I2 => valid_bit_cnt(2),
      O => \valid_bit_cnt[4]_i_10_n_0\
    );
\valid_bit_cnt[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA80A080AA800080"
    )
        port map (
      I0 => match_found_i_2_n_0,
      I1 => Q(2),
      I2 => \axi_rdata_reg[21]\(20),
      I3 => \valid_bit_cnt[4]_i_3_n_0\,
      I4 => \valid_bit_cnt[4]_i_4_n_0\,
      I5 => valid_bit_cnt(4),
      O => \valid_bit_cnt__0\(4)
    );
\valid_bit_cnt[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFBAFFBAFFBAFFFF"
    )
        port map (
      I0 => \last_match_win[15]_i_6_n_0\,
      I1 => \valid_bit_cnt[4]_i_4_n_0\,
      I2 => \last_match_win[15]_i_5_n_0\,
      I3 => \last_match_win[15]_i_4_n_0\,
      I4 => \valid_bit_cnt[4]_i_5_n_0\,
      I5 => \valid_bit_cnt[2]_i_2_n_0\,
      O => \valid_bit_cnt[4]_i_3_n_0\
    );
\valid_bit_cnt[4]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000F0220000"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(19),
      I1 => \axi_rdata_reg[21]\(20),
      I2 => valid_bit_cnt(3),
      I3 => \valid_bit_cnt[4]_i_6_n_0\,
      I4 => \valid_bit_cnt[3]_i_3_n_0\,
      I5 => \valid_bit_cnt[4]_i_7_n_0\,
      O => \valid_bit_cnt[4]_i_4_n_0\
    );
\valid_bit_cnt[4]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(18),
      I1 => \axi_rdata_reg[21]\(20),
      O => \valid_bit_cnt[4]_i_5_n_0\
    );
\valid_bit_cnt[4]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBBBBBBBAAABABBB"
    )
        port map (
      I0 => \valid_bit_cnt[3]_i_5_n_0\,
      I1 => \valid_bit_cnt[4]_i_8_n_0\,
      I2 => \valid_bit_cnt[4]_i_9_n_0\,
      I3 => valid_bit_cnt(1),
      I4 => \valid_bit_cnt[1]_i_3_n_0\,
      I5 => \valid_bit_cnt[4]_i_10_n_0\,
      O => \valid_bit_cnt[4]_i_6_n_0\
    );
\valid_bit_cnt[4]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F5FFFFFFF5FFF3F3"
    )
        port map (
      I0 => valid_bit_cnt(2),
      I1 => \valid_bit_cnt[4]_i_5_n_0\,
      I2 => \valid_bit_cnt[0]_i_3_n_0\,
      I3 => valid_bit_cnt(1),
      I4 => \valid_bit_cnt[4]_i_6_n_0\,
      I5 => \valid_bit_cnt[1]_i_3_n_0\,
      O => \valid_bit_cnt[4]_i_7_n_0\
    );
\valid_bit_cnt[4]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FCFFFCFFFC44FCF4"
    )
        port map (
      I0 => \axi_rdata_reg[21]\(19),
      I1 => valid_bit_cnt(3),
      I2 => valid_bit_cnt(2),
      I3 => \axi_rdata_reg[21]\(20),
      I4 => \axi_rdata_reg[21]\(18),
      I5 => valid_bit_cnt(4),
      O => \valid_bit_cnt[4]_i_8_n_0\
    );
\valid_bit_cnt[4]_i_9\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A2"
    )
        port map (
      I0 => valid_bit_cnt(0),
      I1 => \axi_rdata_reg[21]\(16),
      I2 => \axi_rdata_reg[21]\(20),
      O => \valid_bit_cnt[4]_i_9_n_0\
    );
\valid_bit_cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \valid_bit_cnt[4]_i_1_n_0\,
      D => \valid_bit_cnt__0\(0),
      Q => valid_bit_cnt(0),
      R => '0'
    );
\valid_bit_cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \valid_bit_cnt[4]_i_1_n_0\,
      D => \valid_bit_cnt__0\(1),
      Q => valid_bit_cnt(1),
      R => '0'
    );
\valid_bit_cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \valid_bit_cnt[4]_i_1_n_0\,
      D => \valid_bit_cnt__0\(2),
      Q => valid_bit_cnt(2),
      R => '0'
    );
\valid_bit_cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \valid_bit_cnt[4]_i_1_n_0\,
      D => \valid_bit_cnt__0\(3),
      Q => valid_bit_cnt(3),
      R => '0'
    );
\valid_bit_cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \valid_bit_cnt[4]_i_1_n_0\,
      D => \valid_bit_cnt__0\(4),
      Q => valid_bit_cnt(4),
      R => '0'
    );
\window_reg[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \window_reg_reg[0]_i_2_n_0\,
      I1 => \window_reg_reg[0]_i_3_n_0\,
      I2 => tx_idx_reg(4),
      I3 => \window_reg_reg[0]_i_4_n_0\,
      I4 => tx_idx_reg(3),
      I5 => \window_reg_reg[0]_i_5_n_0\,
      O => next_window(0)
    );
\window_reg[0]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \stream_buf_reg_n_0_[11]\,
      I1 => \stream_buf_reg_n_0_[10]\,
      I2 => tx_idx_reg(1),
      I3 => \stream_buf_reg_n_0_[9]\,
      I4 => tx_idx_reg(0),
      I5 => \stream_buf_reg_n_0_[8]\,
      O => \window_reg[0]_i_10_n_0\
    );
\window_reg[0]_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \stream_buf_reg_n_0_[15]\,
      I1 => \stream_buf_reg_n_0_[14]\,
      I2 => tx_idx_reg(1),
      I3 => \stream_buf_reg_n_0_[13]\,
      I4 => tx_idx_reg(0),
      I5 => \stream_buf_reg_n_0_[12]\,
      O => \window_reg[0]_i_11_n_0\
    );
\window_reg[0]_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \stream_buf_reg_n_0_[3]\,
      I1 => \stream_buf_reg_n_0_[2]\,
      I2 => tx_idx_reg(1),
      I3 => \stream_buf_reg_n_0_[1]\,
      I4 => tx_idx_reg(0),
      I5 => \stream_buf_reg_n_0_[0]\,
      O => \window_reg[0]_i_12_n_0\
    );
\window_reg[0]_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \stream_buf_reg_n_0_[7]\,
      I1 => \stream_buf_reg_n_0_[6]\,
      I2 => tx_idx_reg(1),
      I3 => \stream_buf_reg_n_0_[5]\,
      I4 => tx_idx_reg(0),
      I5 => \stream_buf_reg_n_0_[4]\,
      O => \window_reg[0]_i_13_n_0\
    );
\window_reg[0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \stream_buf_reg_n_0_[27]\,
      I1 => \stream_buf_reg_n_0_[26]\,
      I2 => tx_idx_reg(1),
      I3 => \stream_buf_reg_n_0_[25]\,
      I4 => tx_idx_reg(0),
      I5 => \stream_buf_reg_n_0_[24]\,
      O => \window_reg[0]_i_6_n_0\
    );
\window_reg[0]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \stream_buf_reg_n_0_[31]\,
      I1 => \stream_buf_reg_n_0_[30]\,
      I2 => tx_idx_reg(1),
      I3 => \stream_buf_reg_n_0_[29]\,
      I4 => tx_idx_reg(0),
      I5 => \stream_buf_reg_n_0_[28]\,
      O => \window_reg[0]_i_7_n_0\
    );
\window_reg[0]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \stream_buf_reg_n_0_[19]\,
      I1 => \stream_buf_reg_n_0_[18]\,
      I2 => tx_idx_reg(1),
      I3 => \stream_buf_reg_n_0_[17]\,
      I4 => tx_idx_reg(0),
      I5 => \stream_buf_reg_n_0_[16]\,
      O => \window_reg[0]_i_8_n_0\
    );
\window_reg[0]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AFA0CFCFAFA0C0C0"
    )
        port map (
      I0 => \stream_buf_reg_n_0_[23]\,
      I1 => \stream_buf_reg_n_0_[22]\,
      I2 => tx_idx_reg(1),
      I3 => \stream_buf_reg_n_0_[21]\,
      I4 => tx_idx_reg(0),
      I5 => \stream_buf_reg_n_0_[20]\,
      O => \window_reg[0]_i_9_n_0\
    );
\window_reg[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000D00000"
    )
        port map (
      I0 => Q(1),
      I1 => prev_soft_clear,
      I2 => Q(0),
      I3 => \curr_state_reg_n_0_[0]\,
      I4 => \curr_state_reg_n_0_[1]\,
      I5 => \curr_state_reg_n_0_[2]\,
      O => window_reg
    );
\window_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => next_window(0),
      Q => core_window_dbg(0),
      R => match_cnt
    );
\window_reg_reg[0]_i_2\: unisim.vcomponents.MUXF7
     port map (
      I0 => \window_reg[0]_i_6_n_0\,
      I1 => \window_reg[0]_i_7_n_0\,
      O => \window_reg_reg[0]_i_2_n_0\,
      S => tx_idx_reg(2)
    );
\window_reg_reg[0]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \window_reg[0]_i_8_n_0\,
      I1 => \window_reg[0]_i_9_n_0\,
      O => \window_reg_reg[0]_i_3_n_0\,
      S => tx_idx_reg(2)
    );
\window_reg_reg[0]_i_4\: unisim.vcomponents.MUXF7
     port map (
      I0 => \window_reg[0]_i_10_n_0\,
      I1 => \window_reg[0]_i_11_n_0\,
      O => \window_reg_reg[0]_i_4_n_0\,
      S => tx_idx_reg(2)
    );
\window_reg_reg[0]_i_5\: unisim.vcomponents.MUXF7
     port map (
      I0 => \window_reg[0]_i_12_n_0\,
      I1 => \window_reg[0]_i_13_n_0\,
      O => \window_reg_reg[0]_i_5_n_0\,
      S => tx_idx_reg(2)
    );
\window_reg_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(9),
      Q => core_window_dbg(10),
      R => match_cnt
    );
\window_reg_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(10),
      Q => core_window_dbg(11),
      R => match_cnt
    );
\window_reg_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(11),
      Q => core_window_dbg(12),
      R => match_cnt
    );
\window_reg_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(12),
      Q => core_window_dbg(13),
      R => match_cnt
    );
\window_reg_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(13),
      Q => core_window_dbg(14),
      R => match_cnt
    );
\window_reg_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(14),
      Q => data5(15),
      R => match_cnt
    );
\window_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(0),
      Q => core_window_dbg(1),
      R => match_cnt
    );
\window_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(1),
      Q => core_window_dbg(2),
      R => match_cnt
    );
\window_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(2),
      Q => core_window_dbg(3),
      R => match_cnt
    );
\window_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(3),
      Q => core_window_dbg(4),
      R => match_cnt
    );
\window_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(4),
      Q => core_window_dbg(5),
      R => match_cnt
    );
\window_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(5),
      Q => core_window_dbg(6),
      R => match_cnt
    );
\window_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(6),
      Q => core_window_dbg(7),
      R => match_cnt
    );
\window_reg_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(7),
      Q => core_window_dbg(8),
      R => match_cnt
    );
\window_reg_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => window_reg,
      D => core_window_dbg(8),
      Q => core_window_dbg(9),
      R => match_cnt
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_de_70_seqdetect_ip_0_0_seqdetect_ip_slave_lite_v1_0_S00_AXI is
  port (
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    match_led : out STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_de_70_seqdetect_ip_0_0_seqdetect_ip_slave_lite_v1_0_S00_AXI : entity is "seqdetect_ip_slave_lite_v1_0_S00_AXI";
end design_de_70_seqdetect_ip_0_0_seqdetect_ip_slave_lite_v1_0_S00_AXI;

architecture STRUCTURE of design_de_70_seqdetect_ip_0_0_seqdetect_ip_slave_lite_v1_0_S00_AXI is
  signal \FSM_onehot_state_read[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_read[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_read[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_read_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_onehot_state_read_reg_n_0_[2]\ : STD_LOGIC;
  signal \FSM_onehot_state_write[0]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_write[1]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_write[2]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_write_reg_n_0_[0]\ : STD_LOGIC;
  signal \FSM_onehot_state_write_reg_n_0_[2]\ : STD_LOGIC;
  signal \axi_araddr[2]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[3]_i_1_n_0\ : STD_LOGIC;
  signal \axi_araddr[4]_i_1_n_0\ : STD_LOGIC;
  signal axi_arready_i_1_n_0 : STD_LOGIC;
  signal axi_awready_i_2_n_0 : STD_LOGIC;
  signal axi_bvalid : STD_LOGIC;
  signal axi_bvalid_i_1_n_0 : STD_LOGIC;
  signal axi_rdata : STD_LOGIC;
  signal \axi_rdata[13]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[14]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[15]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[1]_i_3_n_0\ : STD_LOGIC;
  signal \axi_rdata[22]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[23]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[24]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[25]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[26]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[27]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[28]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[29]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[30]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[31]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[5]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[6]_i_2_n_0\ : STD_LOGIC;
  signal \axi_rdata[7]_i_2_n_0\ : STD_LOGIC;
  signal axi_rvalid_i_1_n_0 : STD_LOGIC;
  signal raw_pat_len : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal reg_data_out : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^s00_axi_arready\ : STD_LOGIC;
  signal \^s00_axi_bvalid\ : STD_LOGIC;
  signal \^s00_axi_rvalid\ : STD_LOGIC;
  signal \^s00_axi_wready\ : STD_LOGIC;
  signal sel0 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal slv_reg0 : STD_LOGIC_VECTOR ( 31 downto 2 );
  signal \slv_reg0[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0[7]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[0]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[10]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[11]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[12]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[13]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[1]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[3]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[4]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[5]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[8]\ : STD_LOGIC;
  signal \slv_reg0_reg_n_0_[9]\ : STD_LOGIC;
  signal \slv_reg1[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1[7]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[0]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[10]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[11]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[12]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[13]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[14]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[15]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[1]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[21]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[22]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[23]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[24]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[25]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[26]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[27]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[28]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[29]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[2]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[30]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[31]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[3]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[4]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[5]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[6]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[7]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[8]\ : STD_LOGIC;
  signal \slv_reg1_reg_n_0_[9]\ : STD_LOGIC;
  signal slv_reg2 : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \slv_reg2[15]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[23]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[31]_i_1_n_0\ : STD_LOGIC;
  signal \slv_reg2[7]_i_1_n_0\ : STD_LOGIC;
  signal u_seqdetect_core_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_onehot_state_read[1]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \FSM_onehot_state_read[2]_i_1\ : label is "soft_lutpair15";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_read_reg[0]\ : label is "rd_idle:001,rd_exec:010,rd_data:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_read_reg[1]\ : label is "rd_idle:001,rd_exec:010,rd_data:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_read_reg[2]\ : label is "rd_idle:001,rd_exec:010,rd_data:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_write_reg[0]\ : label is "wr_idle:001,wr_exec:010,wr_resp:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_write_reg[1]\ : label is "wr_idle:001,wr_exec:010,wr_resp:100,";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_write_reg[2]\ : label is "wr_idle:001,wr_exec:010,wr_resp:100,";
begin
  s00_axi_arready <= \^s00_axi_arready\;
  s00_axi_bvalid <= \^s00_axi_bvalid\;
  s00_axi_rvalid <= \^s00_axi_rvalid\;
  s00_axi_wready <= \^s00_axi_wready\;
\FSM_onehot_state_read[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CCC8DDC8"
    )
        port map (
      I0 => axi_rdata,
      I1 => \FSM_onehot_state_read_reg_n_0_[2]\,
      I2 => s00_axi_rready,
      I3 => \FSM_onehot_state_read_reg_n_0_[0]\,
      I4 => s00_axi_arvalid,
      O => \FSM_onehot_state_read[0]_i_1_n_0\
    );
\FSM_onehot_state_read[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF00EA00"
    )
        port map (
      I0 => axi_rdata,
      I1 => \FSM_onehot_state_read_reg_n_0_[2]\,
      I2 => s00_axi_rready,
      I3 => \FSM_onehot_state_read_reg_n_0_[0]\,
      I4 => s00_axi_arvalid,
      O => \FSM_onehot_state_read[1]_i_1_n_0\
    );
\FSM_onehot_state_read[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAEAEAE"
    )
        port map (
      I0 => axi_rdata,
      I1 => \FSM_onehot_state_read_reg_n_0_[2]\,
      I2 => s00_axi_rready,
      I3 => \FSM_onehot_state_read_reg_n_0_[0]\,
      I4 => s00_axi_arvalid,
      O => \FSM_onehot_state_read[2]_i_1_n_0\
    );
\FSM_onehot_state_read_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state_read[0]_i_1_n_0\,
      Q => \FSM_onehot_state_read_reg_n_0_[0]\,
      S => u_seqdetect_core_n_0
    );
\FSM_onehot_state_read_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state_read[1]_i_1_n_0\,
      Q => axi_rdata,
      R => u_seqdetect_core_n_0
    );
\FSM_onehot_state_read_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state_read[2]_i_1_n_0\,
      Q => \FSM_onehot_state_read_reg_n_0_[2]\,
      R => u_seqdetect_core_n_0
    );
\FSM_onehot_state_write[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CCC8DDC8DDC8DDC8"
    )
        port map (
      I0 => axi_bvalid,
      I1 => \FSM_onehot_state_write_reg_n_0_[2]\,
      I2 => s00_axi_bready,
      I3 => \FSM_onehot_state_write_reg_n_0_[0]\,
      I4 => s00_axi_wvalid,
      I5 => s00_axi_awvalid,
      O => \FSM_onehot_state_write[0]_i_1_n_0\
    );
\FSM_onehot_state_write[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF00EA00EA00EA00"
    )
        port map (
      I0 => axi_bvalid,
      I1 => \FSM_onehot_state_write_reg_n_0_[2]\,
      I2 => s00_axi_bready,
      I3 => \FSM_onehot_state_write_reg_n_0_[0]\,
      I4 => s00_axi_wvalid,
      I5 => s00_axi_awvalid,
      O => \FSM_onehot_state_write[1]_i_1_n_0\
    );
\FSM_onehot_state_write[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAEAEAEAEAEAEAE"
    )
        port map (
      I0 => axi_bvalid,
      I1 => \FSM_onehot_state_write_reg_n_0_[2]\,
      I2 => s00_axi_bready,
      I3 => \FSM_onehot_state_write_reg_n_0_[0]\,
      I4 => s00_axi_wvalid,
      I5 => s00_axi_awvalid,
      O => \FSM_onehot_state_write[2]_i_1_n_0\
    );
\FSM_onehot_state_write_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state_write[0]_i_1_n_0\,
      Q => \FSM_onehot_state_write_reg_n_0_[0]\,
      S => u_seqdetect_core_n_0
    );
\FSM_onehot_state_write_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state_write[1]_i_1_n_0\,
      Q => axi_bvalid,
      R => u_seqdetect_core_n_0
    );
\FSM_onehot_state_write_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \FSM_onehot_state_write[2]_i_1_n_0\,
      Q => \FSM_onehot_state_write_reg_n_0_[2]\,
      R => u_seqdetect_core_n_0
    );
\axi_araddr[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => s00_axi_araddr(0),
      I1 => \FSM_onehot_state_read_reg_n_0_[0]\,
      I2 => s00_axi_arvalid,
      I3 => sel0(0),
      O => \axi_araddr[2]_i_1_n_0\
    );
\axi_araddr[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => s00_axi_araddr(1),
      I1 => \FSM_onehot_state_read_reg_n_0_[0]\,
      I2 => s00_axi_arvalid,
      I3 => sel0(1),
      O => \axi_araddr[3]_i_1_n_0\
    );
\axi_araddr[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => s00_axi_araddr(2),
      I1 => \FSM_onehot_state_read_reg_n_0_[0]\,
      I2 => s00_axi_arvalid,
      I3 => sel0(2),
      O => \axi_araddr[4]_i_1_n_0\
    );
\axi_araddr_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[2]_i_1_n_0\,
      Q => sel0(0),
      R => u_seqdetect_core_n_0
    );
\axi_araddr_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[3]_i_1_n_0\,
      Q => sel0(1),
      R => u_seqdetect_core_n_0
    );
\axi_araddr_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => \axi_araddr[4]_i_1_n_0\,
      Q => sel0(2),
      R => u_seqdetect_core_n_0
    );
axi_arready_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8B88"
    )
        port map (
      I0 => s00_axi_arvalid,
      I1 => \FSM_onehot_state_read_reg_n_0_[0]\,
      I2 => axi_rdata,
      I3 => \^s00_axi_arready\,
      O => axi_arready_i_1_n_0
    );
axi_arready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_arready_i_1_n_0,
      Q => \^s00_axi_arready\,
      R => u_seqdetect_core_n_0
    );
axi_awready_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"808F8080"
    )
        port map (
      I0 => s00_axi_wvalid,
      I1 => s00_axi_awvalid,
      I2 => \FSM_onehot_state_write_reg_n_0_[0]\,
      I3 => axi_bvalid,
      I4 => \^s00_axi_wready\,
      O => axi_awready_i_2_n_0
    );
axi_awready_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_awready_i_2_n_0,
      Q => \^s00_axi_wready\,
      R => u_seqdetect_core_n_0
    );
axi_bvalid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF15FF00"
    )
        port map (
      I0 => \FSM_onehot_state_write_reg_n_0_[0]\,
      I1 => \FSM_onehot_state_write_reg_n_0_[2]\,
      I2 => s00_axi_bready,
      I3 => axi_bvalid,
      I4 => \^s00_axi_bvalid\,
      O => axi_bvalid_i_1_n_0
    );
axi_bvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_bvalid_i_1_n_0,
      Q => \^s00_axi_bvalid\,
      R => u_seqdetect_core_n_0
    );
\axi_rdata[13]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[13]\,
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[13]\,
      I3 => sel0(1),
      I4 => slv_reg2(13),
      I5 => sel0(2),
      O => \axi_rdata[13]_i_2_n_0\
    );
\axi_rdata[14]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(14),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[14]\,
      I3 => sel0(1),
      I4 => slv_reg2(14),
      I5 => sel0(2),
      O => \axi_rdata[14]_i_2_n_0\
    );
\axi_rdata[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(15),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[15]\,
      I3 => sel0(1),
      I4 => slv_reg2(15),
      I5 => sel0(2),
      O => \axi_rdata[15]_i_2_n_0\
    );
\axi_rdata[1]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAABABF"
    )
        port map (
      I0 => sel0(2),
      I1 => \slv_reg1_reg_n_0_[1]\,
      I2 => sel0(0),
      I3 => \slv_reg0_reg_n_0_[1]\,
      I4 => sel0(1),
      O => \axi_rdata[1]_i_3_n_0\
    );
\axi_rdata[22]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(22),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[22]\,
      I3 => sel0(1),
      I4 => slv_reg2(22),
      I5 => sel0(2),
      O => \axi_rdata[22]_i_2_n_0\
    );
\axi_rdata[23]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(23),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[23]\,
      I3 => sel0(1),
      I4 => slv_reg2(23),
      I5 => sel0(2),
      O => \axi_rdata[23]_i_2_n_0\
    );
\axi_rdata[24]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(24),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[24]\,
      I3 => sel0(1),
      I4 => slv_reg2(24),
      I5 => sel0(2),
      O => \axi_rdata[24]_i_2_n_0\
    );
\axi_rdata[25]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(25),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[25]\,
      I3 => sel0(1),
      I4 => slv_reg2(25),
      I5 => sel0(2),
      O => \axi_rdata[25]_i_2_n_0\
    );
\axi_rdata[26]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(26),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[26]\,
      I3 => sel0(1),
      I4 => slv_reg2(26),
      I5 => sel0(2),
      O => \axi_rdata[26]_i_2_n_0\
    );
\axi_rdata[27]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(27),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[27]\,
      I3 => sel0(1),
      I4 => slv_reg2(27),
      I5 => sel0(2),
      O => \axi_rdata[27]_i_2_n_0\
    );
\axi_rdata[28]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(28),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[28]\,
      I3 => sel0(1),
      I4 => slv_reg2(28),
      I5 => sel0(2),
      O => \axi_rdata[28]_i_2_n_0\
    );
\axi_rdata[29]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(29),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[29]\,
      I3 => sel0(1),
      I4 => slv_reg2(29),
      I5 => sel0(2),
      O => \axi_rdata[29]_i_2_n_0\
    );
\axi_rdata[30]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(30),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[30]\,
      I3 => sel0(1),
      I4 => slv_reg2(30),
      I5 => sel0(2),
      O => \axi_rdata[30]_i_2_n_0\
    );
\axi_rdata[31]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(31),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[31]\,
      I3 => sel0(1),
      I4 => slv_reg2(31),
      I5 => sel0(2),
      O => \axi_rdata[31]_i_2_n_0\
    );
\axi_rdata[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => \slv_reg0_reg_n_0_[5]\,
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[5]\,
      I3 => sel0(1),
      I4 => slv_reg2(5),
      I5 => sel0(2),
      O => \axi_rdata[5]_i_2_n_0\
    );
\axi_rdata[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(6),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[6]\,
      I3 => sel0(1),
      I4 => slv_reg2(6),
      I5 => sel0(2),
      O => \axi_rdata[6]_i_2_n_0\
    );
\axi_rdata[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000033E200E2"
    )
        port map (
      I0 => slv_reg0(7),
      I1 => sel0(0),
      I2 => \slv_reg1_reg_n_0_[7]\,
      I3 => sel0(1),
      I4 => slv_reg2(7),
      I5 => sel0(2),
      O => \axi_rdata[7]_i_2_n_0\
    );
\axi_rdata_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(0),
      Q => s00_axi_rdata(0),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(10),
      Q => s00_axi_rdata(10),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(11),
      Q => s00_axi_rdata(11),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(12),
      Q => s00_axi_rdata(12),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(13),
      Q => s00_axi_rdata(13),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(14),
      Q => s00_axi_rdata(14),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(15),
      Q => s00_axi_rdata(15),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(16),
      Q => s00_axi_rdata(16),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(17),
      Q => s00_axi_rdata(17),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(18),
      Q => s00_axi_rdata(18),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(19),
      Q => s00_axi_rdata(19),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(1),
      Q => s00_axi_rdata(1),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(20),
      Q => s00_axi_rdata(20),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(21),
      Q => s00_axi_rdata(21),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(22),
      Q => s00_axi_rdata(22),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(23),
      Q => s00_axi_rdata(23),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(24),
      Q => s00_axi_rdata(24),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(25),
      Q => s00_axi_rdata(25),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(26),
      Q => s00_axi_rdata(26),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(27),
      Q => s00_axi_rdata(27),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(28),
      Q => s00_axi_rdata(28),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(29),
      Q => s00_axi_rdata(29),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(2),
      Q => s00_axi_rdata(2),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(30),
      Q => s00_axi_rdata(30),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(31),
      Q => s00_axi_rdata(31),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(3),
      Q => s00_axi_rdata(3),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(4),
      Q => s00_axi_rdata(4),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(5),
      Q => s00_axi_rdata(5),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(6),
      Q => s00_axi_rdata(6),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(7),
      Q => s00_axi_rdata(7),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(8),
      Q => s00_axi_rdata(8),
      R => u_seqdetect_core_n_0
    );
\axi_rdata_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => axi_rdata,
      D => reg_data_out(9),
      Q => s00_axi_rdata(9),
      R => u_seqdetect_core_n_0
    );
axi_rvalid_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF15FF00"
    )
        port map (
      I0 => \FSM_onehot_state_read_reg_n_0_[0]\,
      I1 => \FSM_onehot_state_read_reg_n_0_[2]\,
      I2 => s00_axi_rready,
      I3 => axi_rdata,
      I4 => \^s00_axi_rvalid\,
      O => axi_rvalid_i_1_n_0
    );
axi_rvalid_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => '1',
      D => axi_rvalid_i_1_n_0,
      Q => \^s00_axi_rvalid\,
      R => u_seqdetect_core_n_0
    );
\slv_reg0[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_wstrb(1),
      I3 => s00_axi_awaddr(0),
      I4 => s00_axi_awaddr(1),
      O => \slv_reg0[15]_i_1_n_0\
    );
\slv_reg0[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_wstrb(2),
      I3 => s00_axi_awaddr(0),
      I4 => s00_axi_awaddr(1),
      O => \slv_reg0[23]_i_1_n_0\
    );
\slv_reg0[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_wstrb(3),
      I3 => s00_axi_awaddr(0),
      I4 => s00_axi_awaddr(1),
      O => \slv_reg0[31]_i_1_n_0\
    );
\slv_reg0[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000020"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_wstrb(0),
      I3 => s00_axi_awaddr(0),
      I4 => s00_axi_awaddr(1),
      O => \slv_reg0[7]_i_1_n_0\
    );
\slv_reg0_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => \slv_reg0_reg_n_0_[0]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => \slv_reg0_reg_n_0_[10]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => \slv_reg0_reg_n_0_[11]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => \slv_reg0_reg_n_0_[12]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => \slv_reg0_reg_n_0_[13]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => slv_reg0(14),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => slv_reg0(15),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => slv_reg0(16),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => slv_reg0(17),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => slv_reg0(18),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => slv_reg0(19),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => \slv_reg0_reg_n_0_[1]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => slv_reg0(20),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => slv_reg0(21),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => slv_reg0(22),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => slv_reg0(23),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => slv_reg0(24),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => slv_reg0(25),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => slv_reg0(26),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => slv_reg0(27),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => slv_reg0(28),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => slv_reg0(29),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => slv_reg0(2),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => slv_reg0(30),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => slv_reg0(31),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => \slv_reg0_reg_n_0_[3]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => \slv_reg0_reg_n_0_[4]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => \slv_reg0_reg_n_0_[5]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => slv_reg0(6),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => slv_reg0(7),
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => \slv_reg0_reg_n_0_[8]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg0_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg0[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => \slv_reg0_reg_n_0_[9]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_awaddr(1),
      I3 => s00_axi_awaddr(0),
      I4 => s00_axi_wstrb(1),
      O => \slv_reg1[15]_i_1_n_0\
    );
\slv_reg1[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_awaddr(1),
      I3 => s00_axi_awaddr(0),
      I4 => s00_axi_wstrb(2),
      O => \slv_reg1[23]_i_1_n_0\
    );
\slv_reg1[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_awaddr(1),
      I3 => s00_axi_awaddr(0),
      I4 => s00_axi_wstrb(3),
      O => \slv_reg1[31]_i_1_n_0\
    );
\slv_reg1[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_awaddr(1),
      I3 => s00_axi_awaddr(0),
      I4 => s00_axi_wstrb(0),
      O => \slv_reg1[7]_i_1_n_0\
    );
\slv_reg1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => \slv_reg1_reg_n_0_[0]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => \slv_reg1_reg_n_0_[10]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => \slv_reg1_reg_n_0_[11]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => \slv_reg1_reg_n_0_[12]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => \slv_reg1_reg_n_0_[13]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => \slv_reg1_reg_n_0_[14]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => \slv_reg1_reg_n_0_[15]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => raw_pat_len(0),
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => raw_pat_len(1),
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => raw_pat_len(2),
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => raw_pat_len(3),
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => \slv_reg1_reg_n_0_[1]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => raw_pat_len(4),
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => \slv_reg1_reg_n_0_[21]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => \slv_reg1_reg_n_0_[22]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => \slv_reg1_reg_n_0_[23]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => \slv_reg1_reg_n_0_[24]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => \slv_reg1_reg_n_0_[25]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => \slv_reg1_reg_n_0_[26]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => \slv_reg1_reg_n_0_[27]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => \slv_reg1_reg_n_0_[28]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => \slv_reg1_reg_n_0_[29]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => \slv_reg1_reg_n_0_[2]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => \slv_reg1_reg_n_0_[30]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => \slv_reg1_reg_n_0_[31]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => \slv_reg1_reg_n_0_[3]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => \slv_reg1_reg_n_0_[4]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => \slv_reg1_reg_n_0_[5]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => \slv_reg1_reg_n_0_[6]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => \slv_reg1_reg_n_0_[7]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => \slv_reg1_reg_n_0_[8]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg1_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg1[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => \slv_reg1_reg_n_0_[9]\,
      R => u_seqdetect_core_n_0
    );
\slv_reg2[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_awaddr(0),
      I3 => s00_axi_wstrb(1),
      I4 => s00_axi_awaddr(1),
      O => \slv_reg2[15]_i_1_n_0\
    );
\slv_reg2[23]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_awaddr(0),
      I3 => s00_axi_wstrb(2),
      I4 => s00_axi_awaddr(1),
      O => \slv_reg2[23]_i_1_n_0\
    );
\slv_reg2[31]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_awaddr(0),
      I3 => s00_axi_wstrb(3),
      I4 => s00_axi_awaddr(1),
      O => \slv_reg2[31]_i_1_n_0\
    );
\slv_reg2[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"02000000"
    )
        port map (
      I0 => axi_bvalid,
      I1 => s00_axi_awaddr(2),
      I2 => s00_axi_awaddr(0),
      I3 => s00_axi_wstrb(0),
      I4 => s00_axi_awaddr(1),
      O => \slv_reg2[7]_i_1_n_0\
    );
\slv_reg2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(0),
      Q => slv_reg2(0),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(10),
      Q => slv_reg2(10),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(11),
      Q => slv_reg2(11),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(12),
      Q => slv_reg2(12),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(13),
      Q => slv_reg2(13),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(14),
      Q => slv_reg2(14),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(15),
      Q => slv_reg2(15),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(16),
      Q => slv_reg2(16),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(17),
      Q => slv_reg2(17),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(18),
      Q => slv_reg2(18),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(19),
      Q => slv_reg2(19),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(1),
      Q => slv_reg2(1),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(20),
      Q => slv_reg2(20),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(21),
      Q => slv_reg2(21),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(22),
      Q => slv_reg2(22),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[23]_i_1_n_0\,
      D => s00_axi_wdata(23),
      Q => slv_reg2(23),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(24),
      Q => slv_reg2(24),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(25),
      Q => slv_reg2(25),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(26),
      Q => slv_reg2(26),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(27),
      Q => slv_reg2(27),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(28),
      Q => slv_reg2(28),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(29),
      Q => slv_reg2(29),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(2),
      Q => slv_reg2(2),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(30),
      Q => slv_reg2(30),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[31]_i_1_n_0\,
      D => s00_axi_wdata(31),
      Q => slv_reg2(31),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(3),
      Q => slv_reg2(3),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(4),
      Q => slv_reg2(4),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(5),
      Q => slv_reg2(5),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(6),
      Q => slv_reg2(6),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[7]_i_1_n_0\,
      D => s00_axi_wdata(7),
      Q => slv_reg2(7),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(8),
      Q => slv_reg2(8),
      R => u_seqdetect_core_n_0
    );
\slv_reg2_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => s00_axi_aclk,
      CE => \slv_reg2[15]_i_1_n_0\,
      D => s00_axi_wdata(9),
      Q => slv_reg2(9),
      R => u_seqdetect_core_n_0
    );
u_seqdetect_core: entity work.design_de_70_seqdetect_ip_0_0_seqdetect_core
     port map (
      D(31 downto 0) => reg_data_out(31 downto 0),
      Q(17 downto 12) => slv_reg0(21 downto 16),
      Q(11) => \slv_reg0_reg_n_0_[13]\,
      Q(10) => \slv_reg0_reg_n_0_[12]\,
      Q(9) => \slv_reg0_reg_n_0_[11]\,
      Q(8) => \slv_reg0_reg_n_0_[10]\,
      Q(7) => \slv_reg0_reg_n_0_[9]\,
      Q(6) => \slv_reg0_reg_n_0_[8]\,
      Q(5) => \slv_reg0_reg_n_0_[5]\,
      Q(4) => \slv_reg0_reg_n_0_[4]\,
      Q(3) => \slv_reg0_reg_n_0_[3]\,
      Q(2) => slv_reg0(2),
      Q(1) => \slv_reg0_reg_n_0_[1]\,
      Q(0) => \slv_reg0_reg_n_0_[0]\,
      SR(0) => u_seqdetect_core_n_0,
      \axi_rdata_reg[13]\ => \axi_rdata[13]_i_2_n_0\,
      \axi_rdata_reg[14]\ => \axi_rdata[14]_i_2_n_0\,
      \axi_rdata_reg[15]\ => \axi_rdata[15]_i_2_n_0\,
      \axi_rdata_reg[1]\ => \axi_rdata[1]_i_3_n_0\,
      \axi_rdata_reg[21]\(21) => \slv_reg1_reg_n_0_[21]\,
      \axi_rdata_reg[21]\(20 downto 16) => raw_pat_len(4 downto 0),
      \axi_rdata_reg[21]\(15) => \slv_reg1_reg_n_0_[15]\,
      \axi_rdata_reg[21]\(14) => \slv_reg1_reg_n_0_[14]\,
      \axi_rdata_reg[21]\(13) => \slv_reg1_reg_n_0_[13]\,
      \axi_rdata_reg[21]\(12) => \slv_reg1_reg_n_0_[12]\,
      \axi_rdata_reg[21]\(11) => \slv_reg1_reg_n_0_[11]\,
      \axi_rdata_reg[21]\(10) => \slv_reg1_reg_n_0_[10]\,
      \axi_rdata_reg[21]\(9) => \slv_reg1_reg_n_0_[9]\,
      \axi_rdata_reg[21]\(8) => \slv_reg1_reg_n_0_[8]\,
      \axi_rdata_reg[21]\(7) => \slv_reg1_reg_n_0_[7]\,
      \axi_rdata_reg[21]\(6) => \slv_reg1_reg_n_0_[6]\,
      \axi_rdata_reg[21]\(5) => \slv_reg1_reg_n_0_[5]\,
      \axi_rdata_reg[21]\(4) => \slv_reg1_reg_n_0_[4]\,
      \axi_rdata_reg[21]\(3) => \slv_reg1_reg_n_0_[3]\,
      \axi_rdata_reg[21]\(2) => \slv_reg1_reg_n_0_[2]\,
      \axi_rdata_reg[21]\(1) => \slv_reg1_reg_n_0_[1]\,
      \axi_rdata_reg[21]\(0) => \slv_reg1_reg_n_0_[0]\,
      \axi_rdata_reg[22]\ => \axi_rdata[22]_i_2_n_0\,
      \axi_rdata_reg[23]\ => \axi_rdata[23]_i_2_n_0\,
      \axi_rdata_reg[24]\ => \axi_rdata[24]_i_2_n_0\,
      \axi_rdata_reg[25]\ => \axi_rdata[25]_i_2_n_0\,
      \axi_rdata_reg[26]\ => \axi_rdata[26]_i_2_n_0\,
      \axi_rdata_reg[27]\ => \axi_rdata[27]_i_2_n_0\,
      \axi_rdata_reg[28]\ => \axi_rdata[28]_i_2_n_0\,
      \axi_rdata_reg[29]\ => \axi_rdata[29]_i_2_n_0\,
      \axi_rdata_reg[30]\ => \axi_rdata[30]_i_2_n_0\,
      \axi_rdata_reg[31]\ => \axi_rdata[31]_i_2_n_0\,
      \axi_rdata_reg[5]\ => \axi_rdata[5]_i_2_n_0\,
      \axi_rdata_reg[6]\ => \axi_rdata[6]_i_2_n_0\,
      \axi_rdata_reg[7]\ => \axi_rdata[7]_i_2_n_0\,
      match_led => match_led,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_aresetn => s00_axi_aresetn,
      sel0(2 downto 0) => sel0(2 downto 0),
      \stream_buf_reg[31]_0\(31 downto 0) => slv_reg2(31 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_de_70_seqdetect_ip_0_0_seqdetect_ip is
  port (
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    match_led : out STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_rready : in STD_LOGIC;
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_de_70_seqdetect_ip_0_0_seqdetect_ip : entity is "seqdetect_ip";
end design_de_70_seqdetect_ip_0_0_seqdetect_ip;

architecture STRUCTURE of design_de_70_seqdetect_ip_0_0_seqdetect_ip is
begin
seqdetect_ip_slave_lite_v1_0_S00_AXI_inst: entity work.design_de_70_seqdetect_ip_0_0_seqdetect_ip_slave_lite_v1_0_S00_AXI
     port map (
      match_led => match_led,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(2 downto 0),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arready => s00_axi_arready,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(2 downto 0),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wready => s00_axi_wready,
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_de_70_seqdetect_ip_0_0 is
  port (
    match_led : out STD_LOGIC;
    s00_axi_aclk : in STD_LOGIC;
    s00_axi_aresetn : in STD_LOGIC;
    s00_axi_awaddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_awvalid : in STD_LOGIC;
    s00_axi_awready : out STD_LOGIC;
    s00_axi_wdata : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_wstrb : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s00_axi_wvalid : in STD_LOGIC;
    s00_axi_wready : out STD_LOGIC;
    s00_axi_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_bvalid : out STD_LOGIC;
    s00_axi_bready : in STD_LOGIC;
    s00_axi_araddr : in STD_LOGIC_VECTOR ( 4 downto 0 );
    s00_axi_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    s00_axi_arvalid : in STD_LOGIC;
    s00_axi_arready : out STD_LOGIC;
    s00_axi_rdata : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s00_axi_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s00_axi_rvalid : out STD_LOGIC;
    s00_axi_rready : in STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_de_70_seqdetect_ip_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_de_70_seqdetect_ip_0_0 : entity is "design_de_70_seqdetect_ip_0_0,seqdetect_ip,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_de_70_seqdetect_ip_0_0 : entity is "yes";
  attribute x_core_info : string;
  attribute x_core_info of design_de_70_seqdetect_ip_0_0 : entity is "seqdetect_ip,Vivado 2024.1";
end design_de_70_seqdetect_ip_0_0;

architecture STRUCTURE of design_de_70_seqdetect_ip_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^s00_axi_wready\ : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of s00_axi_aclk : signal is "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of s00_axi_aclk : signal is "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_aresetn : signal is "xilinx.com:signal:reset:1.0 S00_AXI_RST RST";
  attribute x_interface_parameter of s00_axi_aresetn : signal is "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute x_interface_info of s00_axi_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute x_interface_info of s00_axi_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute x_interface_info of s00_axi_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute x_interface_info of s00_axi_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute x_interface_info of s00_axi_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute x_interface_info of s00_axi_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute x_interface_info of s00_axi_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute x_interface_info of s00_axi_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute x_interface_info of s00_axi_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute x_interface_info of s00_axi_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute x_interface_info of s00_axi_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute x_interface_info of s00_axi_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute x_interface_parameter of s00_axi_awaddr : signal is "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 6, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute x_interface_info of s00_axi_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute x_interface_info of s00_axi_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute x_interface_info of s00_axi_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute x_interface_info of s00_axi_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute x_interface_info of s00_axi_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute x_interface_info of s00_axi_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
begin
  s00_axi_awready <= \^s00_axi_wready\;
  s00_axi_bresp(1) <= \<const0>\;
  s00_axi_bresp(0) <= \<const0>\;
  s00_axi_rresp(1) <= \<const0>\;
  s00_axi_rresp(0) <= \<const0>\;
  s00_axi_wready <= \^s00_axi_wready\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.design_de_70_seqdetect_ip_0_0_seqdetect_ip
     port map (
      match_led => match_led,
      s00_axi_aclk => s00_axi_aclk,
      s00_axi_araddr(2 downto 0) => s00_axi_araddr(4 downto 2),
      s00_axi_aresetn => s00_axi_aresetn,
      s00_axi_arready => s00_axi_arready,
      s00_axi_arvalid => s00_axi_arvalid,
      s00_axi_awaddr(2 downto 0) => s00_axi_awaddr(4 downto 2),
      s00_axi_awvalid => s00_axi_awvalid,
      s00_axi_bready => s00_axi_bready,
      s00_axi_bvalid => s00_axi_bvalid,
      s00_axi_rdata(31 downto 0) => s00_axi_rdata(31 downto 0),
      s00_axi_rready => s00_axi_rready,
      s00_axi_rvalid => s00_axi_rvalid,
      s00_axi_wdata(31 downto 0) => s00_axi_wdata(31 downto 0),
      s00_axi_wready => \^s00_axi_wready\,
      s00_axi_wstrb(3 downto 0) => s00_axi_wstrb(3 downto 0),
      s00_axi_wvalid => s00_axi_wvalid
    );
end STRUCTURE;
