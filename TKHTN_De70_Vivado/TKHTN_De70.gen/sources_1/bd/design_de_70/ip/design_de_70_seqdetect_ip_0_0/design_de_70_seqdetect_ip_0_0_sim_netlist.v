// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.1 (win64) Build 5076996 Wed May 22 18:37:14 MDT 2024
// Date        : Tue Dec 22 00:58:45 2026
// Host        : LAPTOP-40D58T2P running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/FPT/Documents/VIVADO/TKHTN/TKHTN_De70/TKHTN_De70.gen/sources_1/bd/design_de_70/ip/design_de_70_seqdetect_ip_0_0/design_de_70_seqdetect_ip_0_0_sim_netlist.v
// Design      : design_de_70_seqdetect_ip_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7a35ticsg324-1L
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_de_70_seqdetect_ip_0_0,seqdetect_ip,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* x_core_info = "seqdetect_ip,Vivado 2024.1" *) 
(* NotValidForBitStream *)
module design_de_70_seqdetect_ip_0_0
   (match_led,
    s00_axi_aclk,
    s00_axi_aresetn,
    s00_axi_awaddr,
    s00_axi_awprot,
    s00_axi_awvalid,
    s00_axi_awready,
    s00_axi_wdata,
    s00_axi_wstrb,
    s00_axi_wvalid,
    s00_axi_wready,
    s00_axi_bresp,
    s00_axi_bvalid,
    s00_axi_bready,
    s00_axi_araddr,
    s00_axi_arprot,
    s00_axi_arvalid,
    s00_axi_arready,
    s00_axi_rdata,
    s00_axi_rresp,
    s00_axi_rvalid,
    s00_axi_rready);
  output match_led;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 S00_AXI_CLK CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI_CLK, ASSOCIATED_BUSIF S00_AXI, ASSOCIATED_RESET s00_axi_aresetn, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input s00_axi_aclk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 S00_AXI_RST RST" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI_RST, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input s00_axi_aresetn;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR" *) (* x_interface_parameter = "XIL_INTERFACENAME S00_AXI, WIZ_DATA_WIDTH 32, WIZ_NUM_REG 6, SUPPORTS_NARROW_BURST 0, DATA_WIDTH 32, PROTOCOL AXI4LITE, FREQ_HZ 100000000, ID_WIDTH 0, ADDR_WIDTH 5, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 1, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, NUM_READ_OUTSTANDING 2, NUM_WRITE_OUTSTANDING 2, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [4:0]s00_axi_awaddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT" *) input [2:0]s00_axi_awprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID" *) input s00_axi_awvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY" *) output s00_axi_awready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WDATA" *) input [31:0]s00_axi_wdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB" *) input [3:0]s00_axi_wstrb;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WVALID" *) input s00_axi_wvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI WREADY" *) output s00_axi_wready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BRESP" *) output [1:0]s00_axi_bresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BVALID" *) output s00_axi_bvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI BREADY" *) input s00_axi_bready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR" *) input [4:0]s00_axi_araddr;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT" *) input [2:0]s00_axi_arprot;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID" *) input s00_axi_arvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY" *) output s00_axi_arready;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RDATA" *) output [31:0]s00_axi_rdata;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RRESP" *) output [1:0]s00_axi_rresp;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RVALID" *) output s00_axi_rvalid;
  (* x_interface_info = "xilinx.com:interface:aximm:1.0 S00_AXI RREADY" *) input s00_axi_rready;

  wire \<const0> ;
  wire match_led;
  wire s00_axi_aclk;
  wire [4:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [4:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;

  assign s00_axi_awready = s00_axi_wready;
  assign s00_axi_bresp[1] = \<const0> ;
  assign s00_axi_bresp[0] = \<const0> ;
  assign s00_axi_rresp[1] = \<const0> ;
  assign s00_axi_rresp[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  design_de_70_seqdetect_ip_0_0_seqdetect_ip U0
       (.match_led(match_led),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr[4:2]),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arready(s00_axi_arready),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr[4:2]),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wready(s00_axi_wready),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "seqdetect_core" *) 
module design_de_70_seqdetect_ip_0_0_seqdetect_core
   (SR,
    match_led,
    D,
    Q,
    s00_axi_aclk,
    s00_axi_aresetn,
    \axi_rdata_reg[21] ,
    sel0,
    \stream_buf_reg[31]_0 ,
    \axi_rdata_reg[1] ,
    \axi_rdata_reg[31] ,
    \axi_rdata_reg[5] ,
    \axi_rdata_reg[6] ,
    \axi_rdata_reg[7] ,
    \axi_rdata_reg[13] ,
    \axi_rdata_reg[14] ,
    \axi_rdata_reg[15] ,
    \axi_rdata_reg[22] ,
    \axi_rdata_reg[23] ,
    \axi_rdata_reg[24] ,
    \axi_rdata_reg[25] ,
    \axi_rdata_reg[26] ,
    \axi_rdata_reg[27] ,
    \axi_rdata_reg[28] ,
    \axi_rdata_reg[29] ,
    \axi_rdata_reg[30] );
  output [0:0]SR;
  output match_led;
  output [31:0]D;
  input [17:0]Q;
  input s00_axi_aclk;
  input s00_axi_aresetn;
  input [21:0]\axi_rdata_reg[21] ;
  input [2:0]sel0;
  input [31:0]\stream_buf_reg[31]_0 ;
  input \axi_rdata_reg[1] ;
  input \axi_rdata_reg[31] ;
  input \axi_rdata_reg[5] ;
  input \axi_rdata_reg[6] ;
  input \axi_rdata_reg[7] ;
  input \axi_rdata_reg[13] ;
  input \axi_rdata_reg[14] ;
  input \axi_rdata_reg[15] ;
  input \axi_rdata_reg[22] ;
  input \axi_rdata_reg[23] ;
  input \axi_rdata_reg[24] ;
  input \axi_rdata_reg[25] ;
  input \axi_rdata_reg[26] ;
  input \axi_rdata_reg[27] ;
  input \axi_rdata_reg[28] ;
  input \axi_rdata_reg[29] ;
  input \axi_rdata_reg[30] ;

  wire [31:0]D;
  wire [17:0]Q;
  wire [14:0]SHIFT_LEFT;
  wire [0:0]SR;
  wire \axi_rdata[0]_i_2_n_0 ;
  wire \axi_rdata[0]_i_3_n_0 ;
  wire \axi_rdata[10]_i_2_n_0 ;
  wire \axi_rdata[11]_i_2_n_0 ;
  wire \axi_rdata[12]_i_2_n_0 ;
  wire \axi_rdata[16]_i_2_n_0 ;
  wire \axi_rdata[17]_i_2_n_0 ;
  wire \axi_rdata[18]_i_2_n_0 ;
  wire \axi_rdata[19]_i_2_n_0 ;
  wire \axi_rdata[1]_i_2_n_0 ;
  wire \axi_rdata[20]_i_2_n_0 ;
  wire \axi_rdata[21]_i_2_n_0 ;
  wire \axi_rdata[2]_i_2_n_0 ;
  wire \axi_rdata[2]_i_3_n_0 ;
  wire \axi_rdata[3]_i_2_n_0 ;
  wire \axi_rdata[4]_i_2_n_0 ;
  wire \axi_rdata[8]_i_2_n_0 ;
  wire \axi_rdata[9]_i_2_n_0 ;
  wire \axi_rdata_reg[13] ;
  wire \axi_rdata_reg[14] ;
  wire \axi_rdata_reg[15] ;
  wire \axi_rdata_reg[1] ;
  wire [21:0]\axi_rdata_reg[21] ;
  wire \axi_rdata_reg[22] ;
  wire \axi_rdata_reg[23] ;
  wire \axi_rdata_reg[24] ;
  wire \axi_rdata_reg[25] ;
  wire \axi_rdata_reg[26] ;
  wire \axi_rdata_reg[27] ;
  wire \axi_rdata_reg[28] ;
  wire \axi_rdata_reg[29] ;
  wire \axi_rdata_reg[30] ;
  wire \axi_rdata_reg[31] ;
  wire \axi_rdata_reg[5] ;
  wire \axi_rdata_reg[6] ;
  wire \axi_rdata_reg[7] ;
  wire [14:0]core_window_dbg;
  wire [1:1]curr_state;
  wire \curr_state[0]_i_1_n_0 ;
  wire \curr_state[0]_i_3_n_0 ;
  wire \curr_state[0]_i_4_n_0 ;
  wire \curr_state[0]_i_5_n_0 ;
  wire \curr_state[0]_i_6_n_0 ;
  wire \curr_state[0]_i_7_n_0 ;
  wire \curr_state[0]_i_8_n_0 ;
  wire \curr_state[0]_i_9_n_0 ;
  wire \curr_state[1]_i_1_n_0 ;
  wire \curr_state[1]_i_2_n_0 ;
  wire \curr_state[1]_i_3_n_0 ;
  wire \curr_state[1]_i_4_n_0 ;
  wire \curr_state[1]_i_6_n_0 ;
  wire \curr_state[2]_i_1_n_0 ;
  wire \curr_state_reg_n_0_[0] ;
  wire \curr_state_reg_n_0_[1] ;
  wire \curr_state_reg_n_0_[2] ;
  wire [31:15]data5;
  wire last_match_win;
  wire [15:0]last_match_win0;
  wire \last_match_win[15]_i_10_n_0 ;
  wire \last_match_win[15]_i_11_n_0 ;
  wire \last_match_win[15]_i_12_n_0 ;
  wire \last_match_win[15]_i_13_n_0 ;
  wire \last_match_win[15]_i_14_n_0 ;
  wire \last_match_win[15]_i_15_n_0 ;
  wire \last_match_win[15]_i_16_n_0 ;
  wire \last_match_win[15]_i_17_n_0 ;
  wire \last_match_win[15]_i_18_n_0 ;
  wire \last_match_win[15]_i_19_n_0 ;
  wire \last_match_win[15]_i_20_n_0 ;
  wire \last_match_win[15]_i_3_n_0 ;
  wire \last_match_win[15]_i_4_n_0 ;
  wire \last_match_win[15]_i_5_n_0 ;
  wire \last_match_win[15]_i_6_n_0 ;
  wire \last_match_win[15]_i_7_n_0 ;
  wire \last_match_win[15]_i_8_n_0 ;
  wire \last_match_win[15]_i_9_n_0 ;
  wire [15:1]mask_wide;
  wire mask_wide_carry__0_i_5_n_0;
  wire mask_wide_carry__0_i_6_n_0;
  wire mask_wide_carry__0_i_7_n_0;
  wire mask_wide_carry__0_i_8_n_0;
  wire mask_wide_carry__0_n_0;
  wire mask_wide_carry__0_n_1;
  wire mask_wide_carry__0_n_2;
  wire mask_wide_carry__0_n_3;
  wire mask_wide_carry__1_i_5_n_0;
  wire mask_wide_carry__1_i_6_n_0;
  wire mask_wide_carry__1_i_7_n_0;
  wire mask_wide_carry__1_i_8_n_0;
  wire mask_wide_carry__1_n_0;
  wire mask_wide_carry__1_n_1;
  wire mask_wide_carry__1_n_2;
  wire mask_wide_carry__1_n_3;
  wire mask_wide_carry__2_i_3_n_0;
  wire mask_wide_carry__2_i_4_n_0;
  wire mask_wide_carry__2_i_5_n_0;
  wire mask_wide_carry__2_n_2;
  wire mask_wide_carry__2_n_3;
  wire mask_wide_carry_i_3_n_0;
  wire mask_wide_carry_i_4_n_0;
  wire mask_wide_carry_i_5_n_0;
  wire mask_wide_carry_i_6_n_0;
  wire mask_wide_carry_i_7_n_0;
  wire mask_wide_carry_i_8_n_0;
  wire mask_wide_carry_i_9_n_0;
  wire mask_wide_carry_n_0;
  wire mask_wide_carry_n_1;
  wire mask_wide_carry_n_2;
  wire mask_wide_carry_n_3;
  wire match_cnt;
  wire \match_cnt[0]_i_2_n_0 ;
  wire [31:0]match_cnt_reg;
  wire \match_cnt_reg[0]_i_1_n_0 ;
  wire \match_cnt_reg[0]_i_1_n_1 ;
  wire \match_cnt_reg[0]_i_1_n_2 ;
  wire \match_cnt_reg[0]_i_1_n_3 ;
  wire \match_cnt_reg[0]_i_1_n_4 ;
  wire \match_cnt_reg[0]_i_1_n_5 ;
  wire \match_cnt_reg[0]_i_1_n_6 ;
  wire \match_cnt_reg[0]_i_1_n_7 ;
  wire \match_cnt_reg[12]_i_1_n_0 ;
  wire \match_cnt_reg[12]_i_1_n_1 ;
  wire \match_cnt_reg[12]_i_1_n_2 ;
  wire \match_cnt_reg[12]_i_1_n_3 ;
  wire \match_cnt_reg[12]_i_1_n_4 ;
  wire \match_cnt_reg[12]_i_1_n_5 ;
  wire \match_cnt_reg[12]_i_1_n_6 ;
  wire \match_cnt_reg[12]_i_1_n_7 ;
  wire \match_cnt_reg[16]_i_1_n_0 ;
  wire \match_cnt_reg[16]_i_1_n_1 ;
  wire \match_cnt_reg[16]_i_1_n_2 ;
  wire \match_cnt_reg[16]_i_1_n_3 ;
  wire \match_cnt_reg[16]_i_1_n_4 ;
  wire \match_cnt_reg[16]_i_1_n_5 ;
  wire \match_cnt_reg[16]_i_1_n_6 ;
  wire \match_cnt_reg[16]_i_1_n_7 ;
  wire \match_cnt_reg[20]_i_1_n_0 ;
  wire \match_cnt_reg[20]_i_1_n_1 ;
  wire \match_cnt_reg[20]_i_1_n_2 ;
  wire \match_cnt_reg[20]_i_1_n_3 ;
  wire \match_cnt_reg[20]_i_1_n_4 ;
  wire \match_cnt_reg[20]_i_1_n_5 ;
  wire \match_cnt_reg[20]_i_1_n_6 ;
  wire \match_cnt_reg[20]_i_1_n_7 ;
  wire \match_cnt_reg[24]_i_1_n_0 ;
  wire \match_cnt_reg[24]_i_1_n_1 ;
  wire \match_cnt_reg[24]_i_1_n_2 ;
  wire \match_cnt_reg[24]_i_1_n_3 ;
  wire \match_cnt_reg[24]_i_1_n_4 ;
  wire \match_cnt_reg[24]_i_1_n_5 ;
  wire \match_cnt_reg[24]_i_1_n_6 ;
  wire \match_cnt_reg[24]_i_1_n_7 ;
  wire \match_cnt_reg[28]_i_1_n_1 ;
  wire \match_cnt_reg[28]_i_1_n_2 ;
  wire \match_cnt_reg[28]_i_1_n_3 ;
  wire \match_cnt_reg[28]_i_1_n_4 ;
  wire \match_cnt_reg[28]_i_1_n_5 ;
  wire \match_cnt_reg[28]_i_1_n_6 ;
  wire \match_cnt_reg[28]_i_1_n_7 ;
  wire \match_cnt_reg[4]_i_1_n_0 ;
  wire \match_cnt_reg[4]_i_1_n_1 ;
  wire \match_cnt_reg[4]_i_1_n_2 ;
  wire \match_cnt_reg[4]_i_1_n_3 ;
  wire \match_cnt_reg[4]_i_1_n_4 ;
  wire \match_cnt_reg[4]_i_1_n_5 ;
  wire \match_cnt_reg[4]_i_1_n_6 ;
  wire \match_cnt_reg[4]_i_1_n_7 ;
  wire \match_cnt_reg[8]_i_1_n_0 ;
  wire \match_cnt_reg[8]_i_1_n_1 ;
  wire \match_cnt_reg[8]_i_1_n_2 ;
  wire \match_cnt_reg[8]_i_1_n_3 ;
  wire \match_cnt_reg[8]_i_1_n_4 ;
  wire \match_cnt_reg[8]_i_1_n_5 ;
  wire \match_cnt_reg[8]_i_1_n_6 ;
  wire \match_cnt_reg[8]_i_1_n_7 ;
  wire match_found_i_1_n_0;
  wire match_found_i_2_n_0;
  wire match_led;
  wire [2:2]next_state;
  wire [0:0]next_window;
  wire prev_clr_match;
  wire prev_soft_clear;
  wire prev_start_stream;
  wire pulse_soft_clear;
  wire rem_bits;
  wire \rem_bits[0]_i_1_n_0 ;
  wire \rem_bits[1]_i_1_n_0 ;
  wire \rem_bits[2]_i_1_n_0 ;
  wire \rem_bits[3]_i_1_n_0 ;
  wire \rem_bits[4]_i_1_n_0 ;
  wire \rem_bits[4]_i_2_n_0 ;
  wire \rem_bits[5]_i_1_n_0 ;
  wire \rem_bits[5]_i_3_n_0 ;
  wire \rem_bits[5]_i_4_n_0 ;
  wire \rem_bits_reg_n_0_[0] ;
  wire \rem_bits_reg_n_0_[1] ;
  wire \rem_bits_reg_n_0_[2] ;
  wire \rem_bits_reg_n_0_[3] ;
  wire \rem_bits_reg_n_0_[4] ;
  wire \rem_bits_reg_n_0_[5] ;
  wire s00_axi_aclk;
  wire s00_axi_aresetn;
  wire [2:0]sel0;
  wire stream_buf;
  wire \stream_buf[31]_i_3_n_0 ;
  wire \stream_buf[31]_i_4_n_0 ;
  wire [31:0]\stream_buf_reg[31]_0 ;
  wire \stream_buf_reg_n_0_[0] ;
  wire \stream_buf_reg_n_0_[10] ;
  wire \stream_buf_reg_n_0_[11] ;
  wire \stream_buf_reg_n_0_[12] ;
  wire \stream_buf_reg_n_0_[13] ;
  wire \stream_buf_reg_n_0_[14] ;
  wire \stream_buf_reg_n_0_[15] ;
  wire \stream_buf_reg_n_0_[16] ;
  wire \stream_buf_reg_n_0_[17] ;
  wire \stream_buf_reg_n_0_[18] ;
  wire \stream_buf_reg_n_0_[19] ;
  wire \stream_buf_reg_n_0_[1] ;
  wire \stream_buf_reg_n_0_[20] ;
  wire \stream_buf_reg_n_0_[21] ;
  wire \stream_buf_reg_n_0_[22] ;
  wire \stream_buf_reg_n_0_[23] ;
  wire \stream_buf_reg_n_0_[24] ;
  wire \stream_buf_reg_n_0_[25] ;
  wire \stream_buf_reg_n_0_[26] ;
  wire \stream_buf_reg_n_0_[27] ;
  wire \stream_buf_reg_n_0_[28] ;
  wire \stream_buf_reg_n_0_[29] ;
  wire \stream_buf_reg_n_0_[2] ;
  wire \stream_buf_reg_n_0_[30] ;
  wire \stream_buf_reg_n_0_[31] ;
  wire \stream_buf_reg_n_0_[3] ;
  wire \stream_buf_reg_n_0_[4] ;
  wire \stream_buf_reg_n_0_[5] ;
  wire \stream_buf_reg_n_0_[6] ;
  wire \stream_buf_reg_n_0_[7] ;
  wire \stream_buf_reg_n_0_[8] ;
  wire \stream_buf_reg_n_0_[9] ;
  wire [4:0]tx_idx;
  wire \tx_idx[1]_i_1_n_0 ;
  wire \tx_idx[2]_i_2_n_0 ;
  wire \tx_idx[4]_i_1_n_0 ;
  wire \tx_idx[4]_i_3_n_0 ;
  wire \tx_idx[4]_i_4_n_0 ;
  wire \tx_idx[4]_i_5_n_0 ;
  wire \tx_idx[4]_i_6_n_0 ;
  wire [4:0]tx_idx_reg;
  wire [4:0]valid_bit_cnt;
  wire \valid_bit_cnt[0]_i_2_n_0 ;
  wire \valid_bit_cnt[0]_i_3_n_0 ;
  wire \valid_bit_cnt[1]_i_2_n_0 ;
  wire \valid_bit_cnt[1]_i_3_n_0 ;
  wire \valid_bit_cnt[2]_i_2_n_0 ;
  wire \valid_bit_cnt[2]_i_3_n_0 ;
  wire \valid_bit_cnt[3]_i_2_n_0 ;
  wire \valid_bit_cnt[3]_i_3_n_0 ;
  wire \valid_bit_cnt[3]_i_4_n_0 ;
  wire \valid_bit_cnt[3]_i_5_n_0 ;
  wire \valid_bit_cnt[3]_i_6_n_0 ;
  wire \valid_bit_cnt[3]_i_7_n_0 ;
  wire \valid_bit_cnt[3]_i_8_n_0 ;
  wire \valid_bit_cnt[4]_i_10_n_0 ;
  wire \valid_bit_cnt[4]_i_1_n_0 ;
  wire \valid_bit_cnt[4]_i_3_n_0 ;
  wire \valid_bit_cnt[4]_i_4_n_0 ;
  wire \valid_bit_cnt[4]_i_5_n_0 ;
  wire \valid_bit_cnt[4]_i_6_n_0 ;
  wire \valid_bit_cnt[4]_i_7_n_0 ;
  wire \valid_bit_cnt[4]_i_8_n_0 ;
  wire \valid_bit_cnt[4]_i_9_n_0 ;
  wire [4:0]valid_bit_cnt__0;
  wire window_reg;
  wire \window_reg[0]_i_10_n_0 ;
  wire \window_reg[0]_i_11_n_0 ;
  wire \window_reg[0]_i_12_n_0 ;
  wire \window_reg[0]_i_13_n_0 ;
  wire \window_reg[0]_i_6_n_0 ;
  wire \window_reg[0]_i_7_n_0 ;
  wire \window_reg[0]_i_8_n_0 ;
  wire \window_reg[0]_i_9_n_0 ;
  wire \window_reg_reg[0]_i_2_n_0 ;
  wire \window_reg_reg[0]_i_3_n_0 ;
  wire \window_reg_reg[0]_i_4_n_0 ;
  wire \window_reg_reg[0]_i_5_n_0 ;
  wire [3:2]NLW_mask_wide_carry__2_CO_UNCONNECTED;
  wire [3:3]NLW_mask_wide_carry__2_O_UNCONNECTED;
  wire [3:3]\NLW_match_cnt_reg[28]_i_1_CO_UNCONNECTED ;

  LUT1 #(
    .INIT(2'h1)) 
    axi_awready_i_1
       (.I0(s00_axi_aresetn),
        .O(SR));
  LUT6 #(
    .INIT(64'hFFFFE2FF0000E200)) 
    \axi_rdata[0]_i_1 
       (.I0(match_cnt_reg[0]),
        .I1(sel0[0]),
        .I2(core_window_dbg[0]),
        .I3(sel0[2]),
        .I4(sel0[1]),
        .I5(\axi_rdata[0]_i_2_n_0 ),
        .O(D[0]));
  LUT6 #(
    .INIT(64'h0000CC00F0F0CCAA)) 
    \axi_rdata[0]_i_2 
       (.I0(Q[0]),
        .I1(\axi_rdata_reg[21] [0]),
        .I2(\axi_rdata[0]_i_3_n_0 ),
        .I3(sel0[0]),
        .I4(sel0[1]),
        .I5(sel0[2]),
        .O(\axi_rdata[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h2F20)) 
    \axi_rdata[0]_i_3 
       (.I0(\curr_state_reg_n_0_[0] ),
        .I1(\curr_state_reg_n_0_[2] ),
        .I2(sel0[0]),
        .I3(\stream_buf_reg[31]_0 [0]),
        .O(\axi_rdata[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[10]_i_1 
       (.I0(\axi_rdata[10]_i_2_n_0 ),
        .I1(match_cnt_reg[10]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(core_window_dbg[10]),
        .O(D[10]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[10]_i_2 
       (.I0(valid_bit_cnt[2]),
        .I1(\stream_buf_reg[31]_0 [10]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [10]),
        .I4(sel0[0]),
        .I5(Q[8]),
        .O(\axi_rdata[10]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[11]_i_1 
       (.I0(\axi_rdata[11]_i_2_n_0 ),
        .I1(match_cnt_reg[11]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(core_window_dbg[11]),
        .O(D[11]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[11]_i_2 
       (.I0(valid_bit_cnt[3]),
        .I1(\stream_buf_reg[31]_0 [11]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [11]),
        .I4(sel0[0]),
        .I5(Q[9]),
        .O(\axi_rdata[11]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[12]_i_1 
       (.I0(\axi_rdata[12]_i_2_n_0 ),
        .I1(match_cnt_reg[12]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(core_window_dbg[12]),
        .O(D[12]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[12]_i_2 
       (.I0(valid_bit_cnt[4]),
        .I1(\stream_buf_reg[31]_0 [12]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [12]),
        .I4(sel0[0]),
        .I5(Q[10]),
        .O(\axi_rdata[12]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080008)) 
    \axi_rdata[13]_i_1 
       (.I0(match_cnt_reg[13]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(core_window_dbg[13]),
        .I5(\axi_rdata_reg[13] ),
        .O(D[13]));
  LUT6 #(
    .INIT(64'hAAFAAAEAAAAAAAEA)) 
    \axi_rdata[14]_i_1 
       (.I0(\axi_rdata_reg[14] ),
        .I1(match_cnt_reg[14]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(core_window_dbg[14]),
        .O(D[14]));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080008)) 
    \axi_rdata[15]_i_1 
       (.I0(match_cnt_reg[15]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(data5[15]),
        .I5(\axi_rdata_reg[15] ),
        .O(D[15]));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[16]_i_1 
       (.I0(\axi_rdata[16]_i_2_n_0 ),
        .I1(match_cnt_reg[16]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(data5[16]),
        .O(D[16]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[16]_i_2 
       (.I0(\rem_bits_reg_n_0_[0] ),
        .I1(\stream_buf_reg[31]_0 [16]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [16]),
        .I4(sel0[0]),
        .I5(Q[12]),
        .O(\axi_rdata[16]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[17]_i_1 
       (.I0(\axi_rdata[17]_i_2_n_0 ),
        .I1(match_cnt_reg[17]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(data5[17]),
        .O(D[17]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[17]_i_2 
       (.I0(\rem_bits_reg_n_0_[1] ),
        .I1(\stream_buf_reg[31]_0 [17]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [17]),
        .I4(sel0[0]),
        .I5(Q[13]),
        .O(\axi_rdata[17]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[18]_i_1 
       (.I0(\axi_rdata[18]_i_2_n_0 ),
        .I1(match_cnt_reg[18]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(data5[18]),
        .O(D[18]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[18]_i_2 
       (.I0(\rem_bits_reg_n_0_[2] ),
        .I1(\stream_buf_reg[31]_0 [18]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [18]),
        .I4(sel0[0]),
        .I5(Q[14]),
        .O(\axi_rdata[18]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[19]_i_1 
       (.I0(\axi_rdata[19]_i_2_n_0 ),
        .I1(match_cnt_reg[19]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(data5[19]),
        .O(D[19]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[19]_i_2 
       (.I0(\rem_bits_reg_n_0_[3] ),
        .I1(\stream_buf_reg[31]_0 [19]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [19]),
        .I4(sel0[0]),
        .I5(Q[15]),
        .O(\axi_rdata[19]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080008)) 
    \axi_rdata[1]_i_1 
       (.I0(match_cnt_reg[1]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(core_window_dbg[1]),
        .I5(\axi_rdata[1]_i_2_n_0 ),
        .O(D[1]));
  LUT6 #(
    .INIT(64'h000000005DFF5D55)) 
    \axi_rdata[1]_i_2 
       (.I0(sel0[1]),
        .I1(\curr_state_reg_n_0_[1] ),
        .I2(\curr_state_reg_n_0_[2] ),
        .I3(sel0[0]),
        .I4(\stream_buf_reg[31]_0 [1]),
        .I5(\axi_rdata_reg[1] ),
        .O(\axi_rdata[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[20]_i_1 
       (.I0(\axi_rdata[20]_i_2_n_0 ),
        .I1(match_cnt_reg[20]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(data5[20]),
        .O(D[20]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[20]_i_2 
       (.I0(\rem_bits_reg_n_0_[4] ),
        .I1(\stream_buf_reg[31]_0 [20]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(sel0[0]),
        .I5(Q[16]),
        .O(\axi_rdata[20]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[21]_i_1 
       (.I0(\axi_rdata[21]_i_2_n_0 ),
        .I1(match_cnt_reg[21]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(data5[21]),
        .O(D[21]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[21]_i_2 
       (.I0(\rem_bits_reg_n_0_[5] ),
        .I1(\stream_buf_reg[31]_0 [21]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [21]),
        .I4(sel0[0]),
        .I5(Q[17]),
        .O(\axi_rdata[21]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAFAAAEAAAAAAAEA)) 
    \axi_rdata[22]_i_1 
       (.I0(\axi_rdata_reg[22] ),
        .I1(match_cnt_reg[22]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(data5[22]),
        .O(D[22]));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080008)) 
    \axi_rdata[23]_i_1 
       (.I0(match_cnt_reg[23]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(data5[23]),
        .I5(\axi_rdata_reg[23] ),
        .O(D[23]));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080008)) 
    \axi_rdata[24]_i_1 
       (.I0(match_cnt_reg[24]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(data5[24]),
        .I5(\axi_rdata_reg[24] ),
        .O(D[24]));
  LUT6 #(
    .INIT(64'hAAFAAAEAAAAAAAEA)) 
    \axi_rdata[25]_i_1 
       (.I0(\axi_rdata_reg[25] ),
        .I1(match_cnt_reg[25]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(data5[25]),
        .O(D[25]));
  LUT6 #(
    .INIT(64'hAAFAAAEAAAAAAAEA)) 
    \axi_rdata[26]_i_1 
       (.I0(\axi_rdata_reg[26] ),
        .I1(match_cnt_reg[26]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(data5[26]),
        .O(D[26]));
  LUT6 #(
    .INIT(64'hAAFAAAEAAAAAAAEA)) 
    \axi_rdata[27]_i_1 
       (.I0(\axi_rdata_reg[27] ),
        .I1(match_cnt_reg[27]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(data5[27]),
        .O(D[27]));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080008)) 
    \axi_rdata[28]_i_1 
       (.I0(match_cnt_reg[28]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(data5[28]),
        .I5(\axi_rdata_reg[28] ),
        .O(D[28]));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080008)) 
    \axi_rdata[29]_i_1 
       (.I0(match_cnt_reg[29]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(data5[29]),
        .I5(\axi_rdata_reg[29] ),
        .O(D[29]));
  LUT6 #(
    .INIT(64'h320232020000FFFF)) 
    \axi_rdata[2]_i_1 
       (.I0(match_cnt_reg[2]),
        .I1(sel0[1]),
        .I2(sel0[0]),
        .I3(core_window_dbg[2]),
        .I4(\axi_rdata[2]_i_2_n_0 ),
        .I5(sel0[2]),
        .O(D[2]));
  LUT6 #(
    .INIT(64'hC0C0CFCF505F505F)) 
    \axi_rdata[2]_i_2 
       (.I0(\stream_buf_reg[31]_0 [2]),
        .I1(\axi_rdata[2]_i_3_n_0 ),
        .I2(sel0[1]),
        .I3(Q[2]),
        .I4(\axi_rdata_reg[21] [2]),
        .I5(sel0[0]),
        .O(\axi_rdata[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT3 #(
    .INIT(8'hFB)) 
    \axi_rdata[2]_i_3 
       (.I0(\curr_state_reg_n_0_[0] ),
        .I1(\curr_state_reg_n_0_[2] ),
        .I2(\curr_state_reg_n_0_[1] ),
        .O(\axi_rdata[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAAFAAAEAAAAAAAEA)) 
    \axi_rdata[30]_i_1 
       (.I0(\axi_rdata_reg[30] ),
        .I1(match_cnt_reg[30]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(data5[30]),
        .O(D[30]));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080008)) 
    \axi_rdata[31]_i_1 
       (.I0(match_cnt_reg[31]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(data5[31]),
        .I5(\axi_rdata_reg[31] ),
        .O(D[31]));
  LUT6 #(
    .INIT(64'h0FCF00C00FAF00A0)) 
    \axi_rdata[3]_i_1 
       (.I0(match_cnt_reg[3]),
        .I1(core_window_dbg[3]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(\axi_rdata[3]_i_2_n_0 ),
        .I5(sel0[0]),
        .O(D[3]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[3]_i_2 
       (.I0(\curr_state[1]_i_3_n_0 ),
        .I1(\stream_buf_reg[31]_0 [3]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [3]),
        .I4(sel0[0]),
        .I5(Q[3]),
        .O(\axi_rdata[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[4]_i_1 
       (.I0(\axi_rdata[4]_i_2_n_0 ),
        .I1(match_cnt_reg[4]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(core_window_dbg[4]),
        .O(D[4]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[4]_i_2 
       (.I0(match_led),
        .I1(\stream_buf_reg[31]_0 [4]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [4]),
        .I4(sel0[0]),
        .I5(Q[4]),
        .O(\axi_rdata[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAFAAAEAAAAAAAEA)) 
    \axi_rdata[5]_i_1 
       (.I0(\axi_rdata_reg[5] ),
        .I1(match_cnt_reg[5]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(core_window_dbg[5]),
        .O(D[5]));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080008)) 
    \axi_rdata[6]_i_1 
       (.I0(match_cnt_reg[6]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(core_window_dbg[6]),
        .I5(\axi_rdata_reg[6] ),
        .O(D[6]));
  LUT6 #(
    .INIT(64'hFFFFFFFF0C080008)) 
    \axi_rdata[7]_i_1 
       (.I0(match_cnt_reg[7]),
        .I1(sel0[2]),
        .I2(sel0[1]),
        .I3(sel0[0]),
        .I4(core_window_dbg[7]),
        .I5(\axi_rdata_reg[7] ),
        .O(D[7]));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[8]_i_1 
       (.I0(\axi_rdata[8]_i_2_n_0 ),
        .I1(match_cnt_reg[8]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(core_window_dbg[8]),
        .O(D[8]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[8]_i_2 
       (.I0(valid_bit_cnt[0]),
        .I1(\stream_buf_reg[31]_0 [8]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [8]),
        .I4(sel0[0]),
        .I5(Q[6]),
        .O(\axi_rdata[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0AFA0ACA0A0A0ACA)) 
    \axi_rdata[9]_i_1 
       (.I0(\axi_rdata[9]_i_2_n_0 ),
        .I1(match_cnt_reg[9]),
        .I2(sel0[2]),
        .I3(sel0[1]),
        .I4(sel0[0]),
        .I5(core_window_dbg[9]),
        .O(D[9]));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \axi_rdata[9]_i_2 
       (.I0(valid_bit_cnt[1]),
        .I1(\stream_buf_reg[31]_0 [9]),
        .I2(sel0[1]),
        .I3(\axi_rdata_reg[21] [9]),
        .I4(sel0[0]),
        .I5(Q[7]),
        .O(\axi_rdata[9]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00000000EFEFEFEE)) 
    \curr_state[0]_i_1 
       (.I0(pulse_soft_clear),
        .I1(\curr_state[0]_i_3_n_0 ),
        .I2(\curr_state[0]_i_4_n_0 ),
        .I3(\curr_state[0]_i_5_n_0 ),
        .I4(\curr_state[0]_i_6_n_0 ),
        .I5(\curr_state[0]_i_7_n_0 ),
        .O(\curr_state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \curr_state[0]_i_2 
       (.I0(Q[1]),
        .I1(prev_soft_clear),
        .O(pulse_soft_clear));
  LUT6 #(
    .INIT(64'h00000000002F0000)) 
    \curr_state[0]_i_3 
       (.I0(Q[5]),
        .I1(prev_clr_match),
        .I2(Q[3]),
        .I3(\curr_state_reg_n_0_[1] ),
        .I4(\curr_state_reg_n_0_[2] ),
        .I5(\curr_state_reg_n_0_[0] ),
        .O(\curr_state[0]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \curr_state[0]_i_4 
       (.I0(\curr_state_reg_n_0_[2] ),
        .I1(\stream_buf[31]_i_3_n_0 ),
        .O(\curr_state[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFFF0001)) 
    \curr_state[0]_i_5 
       (.I0(\last_match_win[15]_i_6_n_0 ),
        .I1(\curr_state[0]_i_8_n_0 ),
        .I2(\last_match_win[15]_i_4_n_0 ),
        .I3(\last_match_win[15]_i_3_n_0 ),
        .I4(\curr_state[1]_i_4_n_0 ),
        .I5(\curr_state_reg_n_0_[0] ),
        .O(\curr_state[0]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'h5D55)) 
    \curr_state[0]_i_6 
       (.I0(\curr_state_reg_n_0_[1] ),
        .I1(\curr_state[1]_i_6_n_0 ),
        .I2(Q[3]),
        .I3(\curr_state_reg_n_0_[0] ),
        .O(\curr_state[0]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \curr_state[0]_i_7 
       (.I0(Q[0]),
        .I1(s00_axi_aresetn),
        .O(\curr_state[0]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h44444044)) 
    \curr_state[0]_i_8 
       (.I0(valid_bit_cnt[4]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\valid_bit_cnt[4]_i_7_n_0 ),
        .I3(\valid_bit_cnt[3]_i_3_n_0 ),
        .I4(\curr_state[0]_i_9_n_0 ),
        .O(\curr_state[0]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h0FDD)) 
    \curr_state[0]_i_9 
       (.I0(\axi_rdata_reg[21] [19]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(valid_bit_cnt[3]),
        .I3(\valid_bit_cnt[4]_i_6_n_0 ),
        .O(\curr_state[0]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AABABABA)) 
    \curr_state[1]_i_1 
       (.I0(\curr_state[1]_i_2_n_0 ),
        .I1(\curr_state_reg_n_0_[0] ),
        .I2(\curr_state[1]_i_3_n_0 ),
        .I3(\curr_state[1]_i_4_n_0 ),
        .I4(\valid_bit_cnt[4]_i_3_n_0 ),
        .I5(curr_state),
        .O(\curr_state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h1111111115111111)) 
    \curr_state[1]_i_2 
       (.I0(\curr_state_reg_n_0_[2] ),
        .I1(\stream_buf[31]_i_3_n_0 ),
        .I2(\curr_state[1]_i_6_n_0 ),
        .I3(\curr_state_reg_n_0_[1] ),
        .I4(\curr_state_reg_n_0_[0] ),
        .I5(Q[3]),
        .O(\curr_state[1]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \curr_state[1]_i_3 
       (.I0(\curr_state_reg_n_0_[1] ),
        .I1(\curr_state_reg_n_0_[2] ),
        .O(\curr_state[1]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00000001)) 
    \curr_state[1]_i_4 
       (.I0(\rem_bits_reg_n_0_[2] ),
        .I1(\rem_bits_reg_n_0_[1] ),
        .I2(\rem_bits_reg_n_0_[3] ),
        .I3(\rem_bits_reg_n_0_[4] ),
        .I4(\rem_bits_reg_n_0_[5] ),
        .O(\curr_state[1]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h4FFF)) 
    \curr_state[1]_i_5 
       (.I0(prev_soft_clear),
        .I1(Q[1]),
        .I2(s00_axi_aresetn),
        .I3(Q[0]),
        .O(curr_state));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \curr_state[1]_i_6 
       (.I0(\rem_bits_reg_n_0_[0] ),
        .I1(\rem_bits_reg_n_0_[1] ),
        .I2(\rem_bits_reg_n_0_[2] ),
        .I3(\rem_bits_reg_n_0_[3] ),
        .I4(\rem_bits_reg_n_0_[4] ),
        .I5(\rem_bits_reg_n_0_[5] ),
        .O(\curr_state[1]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h80800080)) 
    \curr_state[2]_i_1 
       (.I0(next_state),
        .I1(Q[0]),
        .I2(s00_axi_aresetn),
        .I3(Q[1]),
        .I4(prev_soft_clear),
        .O(\curr_state[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2400200024002400)) 
    \curr_state[2]_i_2 
       (.I0(\curr_state_reg_n_0_[0] ),
        .I1(\curr_state_reg_n_0_[2] ),
        .I2(\curr_state_reg_n_0_[1] ),
        .I3(Q[3]),
        .I4(prev_clr_match),
        .I5(Q[5]),
        .O(next_state));
  FDRE #(
    .INIT(1'b0)) 
    \curr_state_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\curr_state[0]_i_1_n_0 ),
        .Q(\curr_state_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \curr_state_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\curr_state[1]_i_1_n_0 ),
        .Q(\curr_state_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \curr_state_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\curr_state[2]_i_1_n_0 ),
        .Q(\curr_state_reg_n_0_[2] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA8)) 
    \last_match_win[0]_i_1 
       (.I0(next_window),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [17]),
        .I3(\axi_rdata_reg[21] [16]),
        .I4(\axi_rdata_reg[21] [18]),
        .I5(\axi_rdata_reg[21] [19]),
        .O(last_match_win0[0]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[10]_i_1 
       (.I0(core_window_dbg[9]),
        .I1(mask_wide[10]),
        .O(last_match_win0[10]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[11]_i_1 
       (.I0(core_window_dbg[10]),
        .I1(mask_wide[11]),
        .O(last_match_win0[11]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[12]_i_1 
       (.I0(core_window_dbg[11]),
        .I1(mask_wide[12]),
        .O(last_match_win0[12]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[13]_i_1 
       (.I0(core_window_dbg[12]),
        .I1(mask_wide[13]),
        .O(last_match_win0[13]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[14]_i_1 
       (.I0(core_window_dbg[13]),
        .I1(mask_wide[14]),
        .O(last_match_win0[14]));
  LUT6 #(
    .INIT(64'h0000000002020002)) 
    \last_match_win[15]_i_1 
       (.I0(window_reg),
        .I1(\last_match_win[15]_i_3_n_0 ),
        .I2(\last_match_win[15]_i_4_n_0 ),
        .I3(\last_match_win[15]_i_5_n_0 ),
        .I4(\valid_bit_cnt[4]_i_4_n_0 ),
        .I5(\last_match_win[15]_i_6_n_0 ),
        .O(last_match_win));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h28AA)) 
    \last_match_win[15]_i_10 
       (.I0(\valid_bit_cnt[3]_i_3_n_0 ),
        .I1(valid_bit_cnt[0]),
        .I2(\valid_bit_cnt[0]_i_2_n_0 ),
        .I3(\valid_bit_cnt[4]_i_6_n_0 ),
        .O(\last_match_win[15]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hCCA533A5)) 
    \last_match_win[15]_i_11 
       (.I0(\valid_bit_cnt[1]_i_3_n_0 ),
        .I1(valid_bit_cnt[1]),
        .I2(\valid_bit_cnt[0]_i_2_n_0 ),
        .I3(\valid_bit_cnt[4]_i_6_n_0 ),
        .I4(valid_bit_cnt[0]),
        .O(\last_match_win[15]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h0D00020000000000)) 
    \last_match_win[15]_i_12 
       (.I0(\valid_bit_cnt[4]_i_6_n_0 ),
        .I1(valid_bit_cnt[2]),
        .I2(\axi_rdata_reg[21] [20]),
        .I3(\axi_rdata_reg[21] [18]),
        .I4(\valid_bit_cnt[3]_i_8_n_0 ),
        .I5(\valid_bit_cnt[3]_i_3_n_0 ),
        .O(\last_match_win[15]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT4 #(
    .INIT(16'hBEAA)) 
    \last_match_win[15]_i_13 
       (.I0(SHIFT_LEFT[0]),
        .I1(core_window_dbg[12]),
        .I2(\axi_rdata_reg[21] [13]),
        .I3(mask_wide[13]),
        .O(\last_match_win[15]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h60FFFF6060606060)) 
    \last_match_win[15]_i_14 
       (.I0(core_window_dbg[3]),
        .I1(\axi_rdata_reg[21] [4]),
        .I2(mask_wide[4]),
        .I3(core_window_dbg[11]),
        .I4(\axi_rdata_reg[21] [12]),
        .I5(mask_wide[12]),
        .O(\last_match_win[15]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h60FFFF6060606060)) 
    \last_match_win[15]_i_15 
       (.I0(core_window_dbg[2]),
        .I1(\axi_rdata_reg[21] [3]),
        .I2(mask_wide[3]),
        .I3(core_window_dbg[8]),
        .I4(\axi_rdata_reg[21] [9]),
        .I5(mask_wide[9]),
        .O(\last_match_win[15]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h60FFFF6060606060)) 
    \last_match_win[15]_i_16 
       (.I0(core_window_dbg[9]),
        .I1(\axi_rdata_reg[21] [10]),
        .I2(mask_wide[10]),
        .I3(core_window_dbg[14]),
        .I4(\axi_rdata_reg[21] [15]),
        .I5(mask_wide[15]),
        .O(\last_match_win[15]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h60FFFF6060606060)) 
    \last_match_win[15]_i_17 
       (.I0(core_window_dbg[7]),
        .I1(\axi_rdata_reg[21] [8]),
        .I2(mask_wide[8]),
        .I3(core_window_dbg[6]),
        .I4(\axi_rdata_reg[21] [7]),
        .I5(mask_wide[7]),
        .O(\last_match_win[15]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h60FFFF6060606060)) 
    \last_match_win[15]_i_18 
       (.I0(core_window_dbg[0]),
        .I1(\axi_rdata_reg[21] [1]),
        .I2(mask_wide[1]),
        .I3(core_window_dbg[1]),
        .I4(\axi_rdata_reg[21] [2]),
        .I5(mask_wide[2]),
        .O(\last_match_win[15]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h60FFFF6060606060)) 
    \last_match_win[15]_i_19 
       (.I0(core_window_dbg[5]),
        .I1(\axi_rdata_reg[21] [6]),
        .I2(mask_wide[6]),
        .I3(core_window_dbg[10]),
        .I4(\axi_rdata_reg[21] [11]),
        .I5(mask_wide[11]),
        .O(\last_match_win[15]_i_19_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[15]_i_2 
       (.I0(core_window_dbg[14]),
        .I1(mask_wide[15]),
        .O(last_match_win0[15]));
  LUT6 #(
    .INIT(64'h60FFFF6060606060)) 
    \last_match_win[15]_i_20 
       (.I0(core_window_dbg[13]),
        .I1(\axi_rdata_reg[21] [14]),
        .I2(mask_wide[14]),
        .I3(core_window_dbg[4]),
        .I4(\axi_rdata_reg[21] [5]),
        .I5(mask_wide[5]),
        .O(\last_match_win[15]_i_20_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h00D0)) 
    \last_match_win[15]_i_3 
       (.I0(\axi_rdata_reg[21] [18]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\valid_bit_cnt[3]_i_3_n_0 ),
        .I3(\valid_bit_cnt[2]_i_3_n_0 ),
        .O(\last_match_win[15]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEFFFFFE)) 
    \last_match_win[15]_i_4 
       (.I0(\last_match_win[15]_i_7_n_0 ),
        .I1(\last_match_win[15]_i_8_n_0 ),
        .I2(\last_match_win[15]_i_9_n_0 ),
        .I3(\axi_rdata_reg[21] [0]),
        .I4(next_window),
        .I5(\last_match_win[15]_i_10_n_0 ),
        .O(\last_match_win[15]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \last_match_win[15]_i_5 
       (.I0(\axi_rdata_reg[21] [20]),
        .I1(valid_bit_cnt[4]),
        .O(\last_match_win[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF4400F400)) 
    \last_match_win[15]_i_6 
       (.I0(\valid_bit_cnt[3]_i_4_n_0 ),
        .I1(\valid_bit_cnt[3]_i_2_n_0 ),
        .I2(\valid_bit_cnt[1]_i_3_n_0 ),
        .I3(\valid_bit_cnt[3]_i_3_n_0 ),
        .I4(\last_match_win[15]_i_11_n_0 ),
        .I5(\last_match_win[15]_i_12_n_0 ),
        .O(\last_match_win[15]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h4405110500000000)) 
    \last_match_win[15]_i_7 
       (.I0(\valid_bit_cnt[1]_i_3_n_0 ),
        .I1(valid_bit_cnt[1]),
        .I2(\valid_bit_cnt[0]_i_2_n_0 ),
        .I3(\valid_bit_cnt[4]_i_6_n_0 ),
        .I4(valid_bit_cnt[0]),
        .I5(\valid_bit_cnt[3]_i_3_n_0 ),
        .O(\last_match_win[15]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \last_match_win[15]_i_8 
       (.I0(\last_match_win[15]_i_13_n_0 ),
        .I1(\last_match_win[15]_i_14_n_0 ),
        .I2(\last_match_win[15]_i_15_n_0 ),
        .I3(\last_match_win[15]_i_16_n_0 ),
        .O(\last_match_win[15]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFFFE)) 
    \last_match_win[15]_i_9 
       (.I0(\last_match_win[15]_i_17_n_0 ),
        .I1(\last_match_win[15]_i_18_n_0 ),
        .I2(\last_match_win[15]_i_19_n_0 ),
        .I3(\last_match_win[15]_i_20_n_0 ),
        .O(\last_match_win[15]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[1]_i_1 
       (.I0(core_window_dbg[0]),
        .I1(mask_wide[1]),
        .O(last_match_win0[1]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[2]_i_1 
       (.I0(core_window_dbg[1]),
        .I1(mask_wide[2]),
        .O(last_match_win0[2]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[3]_i_1 
       (.I0(core_window_dbg[2]),
        .I1(mask_wide[3]),
        .O(last_match_win0[3]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[4]_i_1 
       (.I0(core_window_dbg[3]),
        .I1(mask_wide[4]),
        .O(last_match_win0[4]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[5]_i_1 
       (.I0(core_window_dbg[4]),
        .I1(mask_wide[5]),
        .O(last_match_win0[5]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[6]_i_1 
       (.I0(core_window_dbg[5]),
        .I1(mask_wide[6]),
        .O(last_match_win0[6]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[7]_i_1 
       (.I0(core_window_dbg[6]),
        .I1(mask_wide[7]),
        .O(last_match_win0[7]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[8]_i_1 
       (.I0(core_window_dbg[7]),
        .I1(mask_wide[8]),
        .O(last_match_win0[8]));
  LUT2 #(
    .INIT(4'h8)) 
    \last_match_win[9]_i_1 
       (.I0(core_window_dbg[8]),
        .I1(mask_wide[9]),
        .O(last_match_win0[9]));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[0] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[0]),
        .Q(data5[16]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[10] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[10]),
        .Q(data5[26]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[11] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[11]),
        .Q(data5[27]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[12] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[12]),
        .Q(data5[28]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[13] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[13]),
        .Q(data5[29]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[14] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[14]),
        .Q(data5[30]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[15] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[15]),
        .Q(data5[31]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[1] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[1]),
        .Q(data5[17]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[2] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[2]),
        .Q(data5[18]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[3] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[3]),
        .Q(data5[19]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[4] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[4]),
        .Q(data5[20]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[5] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[5]),
        .Q(data5[21]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[6] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[6]),
        .Q(data5[22]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[7] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[7]),
        .Q(data5[23]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[8] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[8]),
        .Q(data5[24]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \last_match_win_reg[9] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(last_match_win0[9]),
        .Q(data5[25]),
        .R(match_cnt));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 mask_wide_carry
       (.CI(1'b0),
        .CO({mask_wide_carry_n_0,mask_wide_carry_n_1,mask_wide_carry_n_2,mask_wide_carry_n_3}),
        .CYINIT(SHIFT_LEFT[0]),
        .DI({SHIFT_LEFT[4],mask_wide_carry_i_3_n_0,mask_wide_carry_i_4_n_0,mask_wide_carry_i_5_n_0}),
        .O(mask_wide[4:1]),
        .S({mask_wide_carry_i_6_n_0,mask_wide_carry_i_7_n_0,mask_wide_carry_i_8_n_0,mask_wide_carry_i_9_n_0}));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 mask_wide_carry__0
       (.CI(mask_wide_carry_n_0),
        .CO({mask_wide_carry__0_n_0,mask_wide_carry__0_n_1,mask_wide_carry__0_n_2,mask_wide_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI(SHIFT_LEFT[8:5]),
        .O(mask_wide[8:5]),
        .S({mask_wide_carry__0_i_5_n_0,mask_wide_carry__0_i_6_n_0,mask_wide_carry__0_i_7_n_0,mask_wide_carry__0_i_8_n_0}));
  LUT5 #(
    .INIT(32'h00000010)) 
    mask_wide_carry__0_i_1
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [16]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [18]),
        .O(SHIFT_LEFT[8]));
  LUT5 #(
    .INIT(32'h00000080)) 
    mask_wide_carry__0_i_2
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [16]),
        .I2(\axi_rdata_reg[21] [18]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [19]),
        .O(SHIFT_LEFT[7]));
  LUT5 #(
    .INIT(32'h00000040)) 
    mask_wide_carry__0_i_3
       (.I0(\axi_rdata_reg[21] [16]),
        .I1(\axi_rdata_reg[21] [17]),
        .I2(\axi_rdata_reg[21] [18]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [19]),
        .O(SHIFT_LEFT[6]));
  LUT5 #(
    .INIT(32'h00000040)) 
    mask_wide_carry__0_i_4
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [16]),
        .I2(\axi_rdata_reg[21] [18]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [19]),
        .O(SHIFT_LEFT[5]));
  LUT5 #(
    .INIT(32'hFFFFFFEF)) 
    mask_wide_carry__0_i_5
       (.I0(\axi_rdata_reg[21] [18]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [16]),
        .I4(\axi_rdata_reg[21] [17]),
        .O(mask_wide_carry__0_i_5_n_0));
  LUT5 #(
    .INIT(32'hEFFFFFFF)) 
    mask_wide_carry__0_i_6
       (.I0(\axi_rdata_reg[21] [19]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [18]),
        .I3(\axi_rdata_reg[21] [16]),
        .I4(\axi_rdata_reg[21] [17]),
        .O(mask_wide_carry__0_i_6_n_0));
  LUT5 #(
    .INIT(32'hFFFFEFFF)) 
    mask_wide_carry__0_i_7
       (.I0(\axi_rdata_reg[21] [19]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [18]),
        .I3(\axi_rdata_reg[21] [17]),
        .I4(\axi_rdata_reg[21] [16]),
        .O(mask_wide_carry__0_i_7_n_0));
  LUT5 #(
    .INIT(32'hFFFFEFFF)) 
    mask_wide_carry__0_i_8
       (.I0(\axi_rdata_reg[21] [19]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [18]),
        .I3(\axi_rdata_reg[21] [16]),
        .I4(\axi_rdata_reg[21] [17]),
        .O(mask_wide_carry__0_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 mask_wide_carry__1
       (.CI(mask_wide_carry__0_n_0),
        .CO({mask_wide_carry__1_n_0,mask_wide_carry__1_n_1,mask_wide_carry__1_n_2,mask_wide_carry__1_n_3}),
        .CYINIT(1'b0),
        .DI(SHIFT_LEFT[12:9]),
        .O(mask_wide[12:9]),
        .S({mask_wide_carry__1_i_5_n_0,mask_wide_carry__1_i_6_n_0,mask_wide_carry__1_i_7_n_0,mask_wide_carry__1_i_8_n_0}));
  LUT5 #(
    .INIT(32'h00100000)) 
    mask_wide_carry__1_i_1
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [16]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [18]),
        .O(SHIFT_LEFT[12]));
  LUT5 #(
    .INIT(32'h00000080)) 
    mask_wide_carry__1_i_2
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [16]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [18]),
        .O(SHIFT_LEFT[11]));
  LUT5 #(
    .INIT(32'h00000040)) 
    mask_wide_carry__1_i_3
       (.I0(\axi_rdata_reg[21] [16]),
        .I1(\axi_rdata_reg[21] [17]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [18]),
        .O(SHIFT_LEFT[10]));
  LUT5 #(
    .INIT(32'h00000040)) 
    mask_wide_carry__1_i_4
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [16]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [18]),
        .O(SHIFT_LEFT[9]));
  LUT5 #(
    .INIT(32'hFFFFFFDF)) 
    mask_wide_carry__1_i_5
       (.I0(\axi_rdata_reg[21] [18]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [16]),
        .I4(\axi_rdata_reg[21] [17]),
        .O(mask_wide_carry__1_i_5_n_0));
  LUT5 #(
    .INIT(32'hEFFFFFFF)) 
    mask_wide_carry__1_i_6
       (.I0(\axi_rdata_reg[21] [18]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [16]),
        .I4(\axi_rdata_reg[21] [17]),
        .O(mask_wide_carry__1_i_6_n_0));
  LUT5 #(
    .INIT(32'hFFFFEFFF)) 
    mask_wide_carry__1_i_7
       (.I0(\axi_rdata_reg[21] [18]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [17]),
        .I4(\axi_rdata_reg[21] [16]),
        .O(mask_wide_carry__1_i_7_n_0));
  LUT5 #(
    .INIT(32'hFFFFEFFF)) 
    mask_wide_carry__1_i_8
       (.I0(\axi_rdata_reg[21] [18]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [16]),
        .I4(\axi_rdata_reg[21] [17]),
        .O(mask_wide_carry__1_i_8_n_0));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY4 mask_wide_carry__2
       (.CI(mask_wide_carry__1_n_0),
        .CO({NLW_mask_wide_carry__2_CO_UNCONNECTED[3:2],mask_wide_carry__2_n_2,mask_wide_carry__2_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,SHIFT_LEFT[14:13]}),
        .O({NLW_mask_wide_carry__2_O_UNCONNECTED[3],mask_wide[15:13]}),
        .S({1'b0,mask_wide_carry__2_i_3_n_0,mask_wide_carry__2_i_4_n_0,mask_wide_carry__2_i_5_n_0}));
  LUT5 #(
    .INIT(32'h00400000)) 
    mask_wide_carry__2_i_1
       (.I0(\axi_rdata_reg[21] [16]),
        .I1(\axi_rdata_reg[21] [17]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [18]),
        .O(SHIFT_LEFT[14]));
  LUT5 #(
    .INIT(32'h00400000)) 
    mask_wide_carry__2_i_2
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [18]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [16]),
        .O(SHIFT_LEFT[13]));
  LUT5 #(
    .INIT(32'hFF7FFFFF)) 
    mask_wide_carry__2_i_3
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [18]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [16]),
        .O(mask_wide_carry__2_i_3_n_0));
  LUT5 #(
    .INIT(32'hFFFFDFFF)) 
    mask_wide_carry__2_i_4
       (.I0(\axi_rdata_reg[21] [18]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [17]),
        .I4(\axi_rdata_reg[21] [16]),
        .O(mask_wide_carry__2_i_4_n_0));
  LUT5 #(
    .INIT(32'hFFFFDFFF)) 
    mask_wide_carry__2_i_5
       (.I0(\axi_rdata_reg[21] [16]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [18]),
        .I4(\axi_rdata_reg[21] [17]),
        .O(mask_wide_carry__2_i_5_n_0));
  LUT5 #(
    .INIT(32'h00000001)) 
    mask_wide_carry_i_1
       (.I0(\axi_rdata_reg[21] [19]),
        .I1(\axi_rdata_reg[21] [18]),
        .I2(\axi_rdata_reg[21] [16]),
        .I3(\axi_rdata_reg[21] [17]),
        .I4(\axi_rdata_reg[21] [20]),
        .O(SHIFT_LEFT[0]));
  LUT5 #(
    .INIT(32'h00000010)) 
    mask_wide_carry_i_2
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [16]),
        .I2(\axi_rdata_reg[21] [18]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [19]),
        .O(SHIFT_LEFT[4]));
  LUT5 #(
    .INIT(32'h00020000)) 
    mask_wide_carry_i_3
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [18]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [16]),
        .O(mask_wide_carry_i_3_n_0));
  LUT5 #(
    .INIT(32'h00010000)) 
    mask_wide_carry_i_4
       (.I0(\axi_rdata_reg[21] [16]),
        .I1(\axi_rdata_reg[21] [18]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [17]),
        .O(mask_wide_carry_i_4_n_0));
  LUT5 #(
    .INIT(32'h00010000)) 
    mask_wide_carry_i_5
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [18]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [16]),
        .O(mask_wide_carry_i_5_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFEF)) 
    mask_wide_carry_i_6
       (.I0(\axi_rdata_reg[21] [19]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [18]),
        .I3(\axi_rdata_reg[21] [16]),
        .I4(\axi_rdata_reg[21] [17]),
        .O(mask_wide_carry_i_6_n_0));
  LUT5 #(
    .INIT(32'hFFFDFFFF)) 
    mask_wide_carry_i_7
       (.I0(\axi_rdata_reg[21] [16]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [18]),
        .I4(\axi_rdata_reg[21] [17]),
        .O(mask_wide_carry_i_7_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFD)) 
    mask_wide_carry_i_8
       (.I0(\axi_rdata_reg[21] [17]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [18]),
        .I4(\axi_rdata_reg[21] [16]),
        .O(mask_wide_carry_i_8_n_0));
  LUT5 #(
    .INIT(32'hFFFFFFFD)) 
    mask_wide_carry_i_9
       (.I0(\axi_rdata_reg[21] [16]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(\axi_rdata_reg[21] [18]),
        .I4(\axi_rdata_reg[21] [17]),
        .O(mask_wide_carry_i_9_n_0));
  LUT1 #(
    .INIT(2'h1)) 
    \match_cnt[0]_i_2 
       (.I0(match_cnt_reg[0]),
        .O(\match_cnt[0]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[0]_i_1_n_7 ),
        .Q(match_cnt_reg[0]),
        .R(match_cnt));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \match_cnt_reg[0]_i_1 
       (.CI(1'b0),
        .CO({\match_cnt_reg[0]_i_1_n_0 ,\match_cnt_reg[0]_i_1_n_1 ,\match_cnt_reg[0]_i_1_n_2 ,\match_cnt_reg[0]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b1}),
        .O({\match_cnt_reg[0]_i_1_n_4 ,\match_cnt_reg[0]_i_1_n_5 ,\match_cnt_reg[0]_i_1_n_6 ,\match_cnt_reg[0]_i_1_n_7 }),
        .S({match_cnt_reg[3:1],\match_cnt[0]_i_2_n_0 }));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[10] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[8]_i_1_n_5 ),
        .Q(match_cnt_reg[10]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[11] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[8]_i_1_n_4 ),
        .Q(match_cnt_reg[11]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[12] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[12]_i_1_n_7 ),
        .Q(match_cnt_reg[12]),
        .R(match_cnt));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \match_cnt_reg[12]_i_1 
       (.CI(\match_cnt_reg[8]_i_1_n_0 ),
        .CO({\match_cnt_reg[12]_i_1_n_0 ,\match_cnt_reg[12]_i_1_n_1 ,\match_cnt_reg[12]_i_1_n_2 ,\match_cnt_reg[12]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\match_cnt_reg[12]_i_1_n_4 ,\match_cnt_reg[12]_i_1_n_5 ,\match_cnt_reg[12]_i_1_n_6 ,\match_cnt_reg[12]_i_1_n_7 }),
        .S(match_cnt_reg[15:12]));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[13] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[12]_i_1_n_6 ),
        .Q(match_cnt_reg[13]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[14] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[12]_i_1_n_5 ),
        .Q(match_cnt_reg[14]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[15] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[12]_i_1_n_4 ),
        .Q(match_cnt_reg[15]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[16] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[16]_i_1_n_7 ),
        .Q(match_cnt_reg[16]),
        .R(match_cnt));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \match_cnt_reg[16]_i_1 
       (.CI(\match_cnt_reg[12]_i_1_n_0 ),
        .CO({\match_cnt_reg[16]_i_1_n_0 ,\match_cnt_reg[16]_i_1_n_1 ,\match_cnt_reg[16]_i_1_n_2 ,\match_cnt_reg[16]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\match_cnt_reg[16]_i_1_n_4 ,\match_cnt_reg[16]_i_1_n_5 ,\match_cnt_reg[16]_i_1_n_6 ,\match_cnt_reg[16]_i_1_n_7 }),
        .S(match_cnt_reg[19:16]));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[17] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[16]_i_1_n_6 ),
        .Q(match_cnt_reg[17]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[18] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[16]_i_1_n_5 ),
        .Q(match_cnt_reg[18]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[19] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[16]_i_1_n_4 ),
        .Q(match_cnt_reg[19]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[0]_i_1_n_6 ),
        .Q(match_cnt_reg[1]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[20] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[20]_i_1_n_7 ),
        .Q(match_cnt_reg[20]),
        .R(match_cnt));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \match_cnt_reg[20]_i_1 
       (.CI(\match_cnt_reg[16]_i_1_n_0 ),
        .CO({\match_cnt_reg[20]_i_1_n_0 ,\match_cnt_reg[20]_i_1_n_1 ,\match_cnt_reg[20]_i_1_n_2 ,\match_cnt_reg[20]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\match_cnt_reg[20]_i_1_n_4 ,\match_cnt_reg[20]_i_1_n_5 ,\match_cnt_reg[20]_i_1_n_6 ,\match_cnt_reg[20]_i_1_n_7 }),
        .S(match_cnt_reg[23:20]));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[21] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[20]_i_1_n_6 ),
        .Q(match_cnt_reg[21]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[22] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[20]_i_1_n_5 ),
        .Q(match_cnt_reg[22]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[23] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[20]_i_1_n_4 ),
        .Q(match_cnt_reg[23]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[24] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[24]_i_1_n_7 ),
        .Q(match_cnt_reg[24]),
        .R(match_cnt));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \match_cnt_reg[24]_i_1 
       (.CI(\match_cnt_reg[20]_i_1_n_0 ),
        .CO({\match_cnt_reg[24]_i_1_n_0 ,\match_cnt_reg[24]_i_1_n_1 ,\match_cnt_reg[24]_i_1_n_2 ,\match_cnt_reg[24]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\match_cnt_reg[24]_i_1_n_4 ,\match_cnt_reg[24]_i_1_n_5 ,\match_cnt_reg[24]_i_1_n_6 ,\match_cnt_reg[24]_i_1_n_7 }),
        .S(match_cnt_reg[27:24]));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[25] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[24]_i_1_n_6 ),
        .Q(match_cnt_reg[25]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[26] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[24]_i_1_n_5 ),
        .Q(match_cnt_reg[26]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[27] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[24]_i_1_n_4 ),
        .Q(match_cnt_reg[27]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[28] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[28]_i_1_n_7 ),
        .Q(match_cnt_reg[28]),
        .R(match_cnt));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \match_cnt_reg[28]_i_1 
       (.CI(\match_cnt_reg[24]_i_1_n_0 ),
        .CO({\NLW_match_cnt_reg[28]_i_1_CO_UNCONNECTED [3],\match_cnt_reg[28]_i_1_n_1 ,\match_cnt_reg[28]_i_1_n_2 ,\match_cnt_reg[28]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\match_cnt_reg[28]_i_1_n_4 ,\match_cnt_reg[28]_i_1_n_5 ,\match_cnt_reg[28]_i_1_n_6 ,\match_cnt_reg[28]_i_1_n_7 }),
        .S(match_cnt_reg[31:28]));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[29] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[28]_i_1_n_6 ),
        .Q(match_cnt_reg[29]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[0]_i_1_n_5 ),
        .Q(match_cnt_reg[2]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[30] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[28]_i_1_n_5 ),
        .Q(match_cnt_reg[30]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[31] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[28]_i_1_n_4 ),
        .Q(match_cnt_reg[31]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[0]_i_1_n_4 ),
        .Q(match_cnt_reg[3]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[4]_i_1_n_7 ),
        .Q(match_cnt_reg[4]),
        .R(match_cnt));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \match_cnt_reg[4]_i_1 
       (.CI(\match_cnt_reg[0]_i_1_n_0 ),
        .CO({\match_cnt_reg[4]_i_1_n_0 ,\match_cnt_reg[4]_i_1_n_1 ,\match_cnt_reg[4]_i_1_n_2 ,\match_cnt_reg[4]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\match_cnt_reg[4]_i_1_n_4 ,\match_cnt_reg[4]_i_1_n_5 ,\match_cnt_reg[4]_i_1_n_6 ,\match_cnt_reg[4]_i_1_n_7 }),
        .S(match_cnt_reg[7:4]));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[5] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[4]_i_1_n_6 ),
        .Q(match_cnt_reg[5]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[6] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[4]_i_1_n_5 ),
        .Q(match_cnt_reg[6]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[7] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[4]_i_1_n_4 ),
        .Q(match_cnt_reg[7]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[8] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[8]_i_1_n_7 ),
        .Q(match_cnt_reg[8]),
        .R(match_cnt));
  (* ADDER_THRESHOLD = "11" *) 
  CARRY4 \match_cnt_reg[8]_i_1 
       (.CI(\match_cnt_reg[4]_i_1_n_0 ),
        .CO({\match_cnt_reg[8]_i_1_n_0 ,\match_cnt_reg[8]_i_1_n_1 ,\match_cnt_reg[8]_i_1_n_2 ,\match_cnt_reg[8]_i_1_n_3 }),
        .CYINIT(1'b0),
        .DI({1'b0,1'b0,1'b0,1'b0}),
        .O({\match_cnt_reg[8]_i_1_n_4 ,\match_cnt_reg[8]_i_1_n_5 ,\match_cnt_reg[8]_i_1_n_6 ,\match_cnt_reg[8]_i_1_n_7 }),
        .S(match_cnt_reg[11:8]));
  FDRE #(
    .INIT(1'b0)) 
    \match_cnt_reg[9] 
       (.C(s00_axi_aclk),
        .CE(last_match_win),
        .D(\match_cnt_reg[8]_i_1_n_6 ),
        .Q(match_cnt_reg[9]),
        .R(match_cnt));
  LUT6 #(
    .INIT(64'hFF00DF00FF000000)) 
    match_found_i_1
       (.I0(Q[0]),
        .I1(prev_clr_match),
        .I2(Q[5]),
        .I3(match_found_i_2_n_0),
        .I4(last_match_win),
        .I5(match_led),
        .O(match_found_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    match_found_i_2
       (.I0(s00_axi_aresetn),
        .I1(prev_soft_clear),
        .I2(Q[1]),
        .O(match_found_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    match_found_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(match_found_i_1_n_0),
        .Q(match_led),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    prev_clr_match_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(Q[5]),
        .Q(prev_clr_match),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    prev_soft_clear_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(Q[1]),
        .Q(prev_soft_clear),
        .R(SR));
  FDRE #(
    .INIT(1'b0)) 
    prev_start_stream_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(Q[4]),
        .Q(prev_start_stream),
        .R(SR));
  LUT4 #(
    .INIT(16'h202F)) 
    \rem_bits[0]_i_1 
       (.I0(Q[6]),
        .I1(\rem_bits[4]_i_2_n_0 ),
        .I2(stream_buf),
        .I3(\rem_bits_reg_n_0_[0] ),
        .O(\rem_bits[0]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h2F20202F)) 
    \rem_bits[1]_i_1 
       (.I0(Q[7]),
        .I1(\rem_bits[4]_i_2_n_0 ),
        .I2(stream_buf),
        .I3(\rem_bits_reg_n_0_[0] ),
        .I4(\rem_bits_reg_n_0_[1] ),
        .O(\rem_bits[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2F202F202F20202F)) 
    \rem_bits[2]_i_1 
       (.I0(Q[8]),
        .I1(\rem_bits[4]_i_2_n_0 ),
        .I2(stream_buf),
        .I3(\rem_bits_reg_n_0_[2] ),
        .I4(\rem_bits_reg_n_0_[1] ),
        .I5(\rem_bits_reg_n_0_[0] ),
        .O(\rem_bits[2]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h202F2F20)) 
    \rem_bits[3]_i_1 
       (.I0(Q[9]),
        .I1(Q[11]),
        .I2(stream_buf),
        .I3(\rem_bits_reg_n_0_[3] ),
        .I4(\rem_bits[5]_i_4_n_0 ),
        .O(\rem_bits[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h2F20202F2F202F20)) 
    \rem_bits[4]_i_1 
       (.I0(Q[10]),
        .I1(\rem_bits[4]_i_2_n_0 ),
        .I2(stream_buf),
        .I3(\rem_bits_reg_n_0_[4] ),
        .I4(\rem_bits_reg_n_0_[3] ),
        .I5(\rem_bits[5]_i_4_n_0 ),
        .O(\rem_bits[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAA8)) 
    \rem_bits[4]_i_2 
       (.I0(Q[11]),
        .I1(Q[9]),
        .I2(Q[10]),
        .I3(Q[8]),
        .I4(Q[6]),
        .I5(Q[7]),
        .O(\rem_bits[4]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h75555555FFFFFFFF)) 
    \rem_bits[5]_i_1 
       (.I0(Q[0]),
        .I1(\curr_state_reg_n_0_[2] ),
        .I2(\curr_state_reg_n_0_[1] ),
        .I3(\curr_state_reg_n_0_[0] ),
        .I4(Q[3]),
        .I5(match_found_i_2_n_0),
        .O(\rem_bits[5]_i_1_n_0 ));
  LUT2 #(
    .INIT(4'hE)) 
    \rem_bits[5]_i_2 
       (.I0(window_reg),
        .I1(stream_buf),
        .O(rem_bits));
  LUT6 #(
    .INIT(64'hB8B8B88BB8B8B8B8)) 
    \rem_bits[5]_i_3 
       (.I0(Q[11]),
        .I1(stream_buf),
        .I2(\rem_bits_reg_n_0_[5] ),
        .I3(\rem_bits_reg_n_0_[3] ),
        .I4(\rem_bits_reg_n_0_[4] ),
        .I5(\rem_bits[5]_i_4_n_0 ),
        .O(\rem_bits[5]_i_3_n_0 ));
  LUT3 #(
    .INIT(8'h01)) 
    \rem_bits[5]_i_4 
       (.I0(\rem_bits_reg_n_0_[2] ),
        .I1(\rem_bits_reg_n_0_[1] ),
        .I2(\rem_bits_reg_n_0_[0] ),
        .O(\rem_bits[5]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rem_bits_reg[0] 
       (.C(s00_axi_aclk),
        .CE(rem_bits),
        .D(\rem_bits[0]_i_1_n_0 ),
        .Q(\rem_bits_reg_n_0_[0] ),
        .R(\rem_bits[5]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rem_bits_reg[1] 
       (.C(s00_axi_aclk),
        .CE(rem_bits),
        .D(\rem_bits[1]_i_1_n_0 ),
        .Q(\rem_bits_reg_n_0_[1] ),
        .R(\rem_bits[5]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rem_bits_reg[2] 
       (.C(s00_axi_aclk),
        .CE(rem_bits),
        .D(\rem_bits[2]_i_1_n_0 ),
        .Q(\rem_bits_reg_n_0_[2] ),
        .R(\rem_bits[5]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rem_bits_reg[3] 
       (.C(s00_axi_aclk),
        .CE(rem_bits),
        .D(\rem_bits[3]_i_1_n_0 ),
        .Q(\rem_bits_reg_n_0_[3] ),
        .R(\rem_bits[5]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rem_bits_reg[4] 
       (.C(s00_axi_aclk),
        .CE(rem_bits),
        .D(\rem_bits[4]_i_1_n_0 ),
        .Q(\rem_bits_reg_n_0_[4] ),
        .R(\rem_bits[5]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rem_bits_reg[5] 
       (.C(s00_axi_aclk),
        .CE(rem_bits),
        .D(\rem_bits[5]_i_3_n_0 ),
        .Q(\rem_bits_reg_n_0_[5] ),
        .R(\rem_bits[5]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'h2F)) 
    \stream_buf[31]_i_1 
       (.I0(Q[1]),
        .I1(prev_soft_clear),
        .I2(s00_axi_aresetn),
        .O(match_cnt));
  LUT5 #(
    .INIT(32'h11010000)) 
    \stream_buf[31]_i_2 
       (.I0(\curr_state_reg_n_0_[2] ),
        .I1(\stream_buf[31]_i_3_n_0 ),
        .I2(Q[1]),
        .I3(prev_soft_clear),
        .I4(Q[0]),
        .O(stream_buf));
  LUT5 #(
    .INIT(32'hFFFFFFEF)) 
    \stream_buf[31]_i_3 
       (.I0(\stream_buf[31]_i_4_n_0 ),
        .I1(\curr_state_reg_n_0_[1] ),
        .I2(Q[4]),
        .I3(prev_start_stream),
        .I4(SHIFT_LEFT[0]),
        .O(\stream_buf[31]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \stream_buf[31]_i_4 
       (.I0(Q[7]),
        .I1(Q[6]),
        .I2(Q[8]),
        .I3(Q[10]),
        .I4(Q[9]),
        .I5(Q[11]),
        .O(\stream_buf[31]_i_4_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[0] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [0]),
        .Q(\stream_buf_reg_n_0_[0] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[10] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [10]),
        .Q(\stream_buf_reg_n_0_[10] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[11] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [11]),
        .Q(\stream_buf_reg_n_0_[11] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[12] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [12]),
        .Q(\stream_buf_reg_n_0_[12] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[13] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [13]),
        .Q(\stream_buf_reg_n_0_[13] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[14] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [14]),
        .Q(\stream_buf_reg_n_0_[14] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[15] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [15]),
        .Q(\stream_buf_reg_n_0_[15] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[16] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [16]),
        .Q(\stream_buf_reg_n_0_[16] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[17] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [17]),
        .Q(\stream_buf_reg_n_0_[17] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[18] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [18]),
        .Q(\stream_buf_reg_n_0_[18] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[19] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [19]),
        .Q(\stream_buf_reg_n_0_[19] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[1] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [1]),
        .Q(\stream_buf_reg_n_0_[1] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[20] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [20]),
        .Q(\stream_buf_reg_n_0_[20] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[21] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [21]),
        .Q(\stream_buf_reg_n_0_[21] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[22] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [22]),
        .Q(\stream_buf_reg_n_0_[22] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[23] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [23]),
        .Q(\stream_buf_reg_n_0_[23] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[24] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [24]),
        .Q(\stream_buf_reg_n_0_[24] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[25] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [25]),
        .Q(\stream_buf_reg_n_0_[25] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[26] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [26]),
        .Q(\stream_buf_reg_n_0_[26] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[27] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [27]),
        .Q(\stream_buf_reg_n_0_[27] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[28] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [28]),
        .Q(\stream_buf_reg_n_0_[28] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[29] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [29]),
        .Q(\stream_buf_reg_n_0_[29] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[2] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [2]),
        .Q(\stream_buf_reg_n_0_[2] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[30] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [30]),
        .Q(\stream_buf_reg_n_0_[30] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[31] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [31]),
        .Q(\stream_buf_reg_n_0_[31] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[3] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [3]),
        .Q(\stream_buf_reg_n_0_[3] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[4] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [4]),
        .Q(\stream_buf_reg_n_0_[4] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[5] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [5]),
        .Q(\stream_buf_reg_n_0_[5] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[6] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [6]),
        .Q(\stream_buf_reg_n_0_[6] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[7] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [7]),
        .Q(\stream_buf_reg_n_0_[7] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[8] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [8]),
        .Q(\stream_buf_reg_n_0_[8] ),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \stream_buf_reg[9] 
       (.C(s00_axi_aclk),
        .CE(stream_buf),
        .D(\stream_buf_reg[31]_0 [9]),
        .Q(\stream_buf_reg_n_0_[9] ),
        .R(match_cnt));
  LUT4 #(
    .INIT(16'hD1DD)) 
    \tx_idx[0]_i_1 
       (.I0(tx_idx_reg[0]),
        .I1(stream_buf),
        .I2(\rem_bits[4]_i_2_n_0 ),
        .I3(Q[6]),
        .O(tx_idx[0]));
  LUT6 #(
    .INIT(64'hFFA5CCA5FFA533A5)) 
    \tx_idx[1]_i_1 
       (.I0(tx_idx_reg[1]),
        .I1(Q[7]),
        .I2(tx_idx_reg[0]),
        .I3(stream_buf),
        .I4(\rem_bits[4]_i_2_n_0 ),
        .I5(Q[6]),
        .O(\tx_idx[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hD1DD2E22)) 
    \tx_idx[2]_i_1 
       (.I0(tx_idx_reg[2]),
        .I1(stream_buf),
        .I2(\rem_bits[4]_i_2_n_0 ),
        .I3(Q[8]),
        .I4(\tx_idx[2]_i_2_n_0 ),
        .O(tx_idx[2]));
  LUT6 #(
    .INIT(64'hFF050005FF053305)) 
    \tx_idx[2]_i_2 
       (.I0(tx_idx_reg[1]),
        .I1(Q[7]),
        .I2(tx_idx_reg[0]),
        .I3(stream_buf),
        .I4(\rem_bits[4]_i_2_n_0 ),
        .I5(Q[6]),
        .O(\tx_idx[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hD1DD2E22)) 
    \tx_idx[3]_i_1 
       (.I0(tx_idx_reg[3]),
        .I1(stream_buf),
        .I2(Q[11]),
        .I3(Q[9]),
        .I4(\tx_idx[4]_i_6_n_0 ),
        .O(tx_idx[3]));
  LUT5 #(
    .INIT(32'h44F4FFFF)) 
    \tx_idx[4]_i_1 
       (.I0(\tx_idx[4]_i_3_n_0 ),
        .I1(window_reg),
        .I2(Q[1]),
        .I3(prev_soft_clear),
        .I4(s00_axi_aresetn),
        .O(\tx_idx[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hC3AAC355CCAACCAA)) 
    \tx_idx[4]_i_2 
       (.I0(tx_idx_reg[4]),
        .I1(\tx_idx[4]_i_4_n_0 ),
        .I2(\tx_idx[4]_i_5_n_0 ),
        .I3(stream_buf),
        .I4(tx_idx_reg[3]),
        .I5(\tx_idx[4]_i_6_n_0 ),
        .O(tx_idx[4]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFEFF)) 
    \tx_idx[4]_i_3 
       (.I0(tx_idx_reg[2]),
        .I1(tx_idx_reg[1]),
        .I2(tx_idx_reg[4]),
        .I3(Q[0]),
        .I4(tx_idx_reg[0]),
        .I5(tx_idx_reg[3]),
        .O(\tx_idx[4]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \tx_idx[4]_i_4 
       (.I0(Q[10]),
        .I1(Q[11]),
        .O(\tx_idx[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \tx_idx[4]_i_5 
       (.I0(Q[9]),
        .I1(Q[11]),
        .O(\tx_idx[4]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hA202A2A2)) 
    \tx_idx[4]_i_6 
       (.I0(\tx_idx[2]_i_2_n_0 ),
        .I1(tx_idx_reg[2]),
        .I2(stream_buf),
        .I3(\rem_bits[4]_i_2_n_0 ),
        .I4(Q[8]),
        .O(\tx_idx[4]_i_6_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tx_idx_reg[0] 
       (.C(s00_axi_aclk),
        .CE(rem_bits),
        .D(tx_idx[0]),
        .Q(tx_idx_reg[0]),
        .R(\tx_idx[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tx_idx_reg[1] 
       (.C(s00_axi_aclk),
        .CE(rem_bits),
        .D(\tx_idx[1]_i_1_n_0 ),
        .Q(tx_idx_reg[1]),
        .R(\tx_idx[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tx_idx_reg[2] 
       (.C(s00_axi_aclk),
        .CE(rem_bits),
        .D(tx_idx[2]),
        .Q(tx_idx_reg[2]),
        .R(\tx_idx[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tx_idx_reg[3] 
       (.C(s00_axi_aclk),
        .CE(rem_bits),
        .D(tx_idx[3]),
        .Q(tx_idx_reg[3]),
        .R(\tx_idx[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \tx_idx_reg[4] 
       (.C(s00_axi_aclk),
        .CE(rem_bits),
        .D(tx_idx[4]),
        .Q(tx_idx_reg[4]),
        .R(\tx_idx[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hCC0C000C08080808)) 
    \valid_bit_cnt[0]_i_1 
       (.I0(Q[2]),
        .I1(match_found_i_2_n_0),
        .I2(\valid_bit_cnt[0]_i_2_n_0 ),
        .I3(\valid_bit_cnt[3]_i_3_n_0 ),
        .I4(\valid_bit_cnt[0]_i_3_n_0 ),
        .I5(\valid_bit_cnt[4]_i_3_n_0 ),
        .O(valid_bit_cnt__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \valid_bit_cnt[0]_i_2 
       (.I0(\axi_rdata_reg[21] [20]),
        .I1(\axi_rdata_reg[21] [16]),
        .O(\valid_bit_cnt[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'h74)) 
    \valid_bit_cnt[0]_i_3 
       (.I0(valid_bit_cnt[0]),
        .I1(\valid_bit_cnt[4]_i_6_n_0 ),
        .I2(\valid_bit_cnt[0]_i_2_n_0 ),
        .O(\valid_bit_cnt[0]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h444400C0)) 
    \valid_bit_cnt[1]_i_1 
       (.I0(\valid_bit_cnt[1]_i_2_n_0 ),
        .I1(match_found_i_2_n_0),
        .I2(Q[2]),
        .I3(\valid_bit_cnt[1]_i_3_n_0 ),
        .I4(\valid_bit_cnt[4]_i_3_n_0 ),
        .O(valid_bit_cnt__0[1]));
  LUT6 #(
    .INIT(64'hAC5CFFFFA3530000)) 
    \valid_bit_cnt[1]_i_2 
       (.I0(valid_bit_cnt[1]),
        .I1(\valid_bit_cnt[0]_i_2_n_0 ),
        .I2(\valid_bit_cnt[4]_i_6_n_0 ),
        .I3(valid_bit_cnt[0]),
        .I4(\valid_bit_cnt[3]_i_3_n_0 ),
        .I5(\valid_bit_cnt[1]_i_3_n_0 ),
        .O(\valid_bit_cnt[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \valid_bit_cnt[1]_i_3 
       (.I0(\axi_rdata_reg[21] [20]),
        .I1(\axi_rdata_reg[21] [17]),
        .O(\valid_bit_cnt[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000FF0020002000)) 
    \valid_bit_cnt[2]_i_1 
       (.I0(Q[2]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [18]),
        .I3(match_found_i_2_n_0),
        .I4(\valid_bit_cnt[2]_i_2_n_0 ),
        .I5(\valid_bit_cnt[4]_i_3_n_0 ),
        .O(valid_bit_cnt__0[2]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hB8BB)) 
    \valid_bit_cnt[2]_i_2 
       (.I0(\valid_bit_cnt[2]_i_3_n_0 ),
        .I1(\valid_bit_cnt[3]_i_3_n_0 ),
        .I2(\axi_rdata_reg[21] [20]),
        .I3(\axi_rdata_reg[21] [18]),
        .O(\valid_bit_cnt[2]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h5A5533335A553C3C)) 
    \valid_bit_cnt[2]_i_3 
       (.I0(valid_bit_cnt[2]),
        .I1(\valid_bit_cnt[4]_i_5_n_0 ),
        .I2(\valid_bit_cnt[0]_i_3_n_0 ),
        .I3(valid_bit_cnt[1]),
        .I4(\valid_bit_cnt[4]_i_6_n_0 ),
        .I5(\valid_bit_cnt[1]_i_3_n_0 ),
        .O(\valid_bit_cnt[2]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hC8C0C8000800C800)) 
    \valid_bit_cnt[3]_i_1 
       (.I0(Q[2]),
        .I1(match_found_i_2_n_0),
        .I2(\valid_bit_cnt[4]_i_3_n_0 ),
        .I3(\valid_bit_cnt[3]_i_2_n_0 ),
        .I4(\valid_bit_cnt[3]_i_3_n_0 ),
        .I5(\valid_bit_cnt[3]_i_4_n_0 ),
        .O(valid_bit_cnt__0[3]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \valid_bit_cnt[3]_i_2 
       (.I0(\axi_rdata_reg[21] [19]),
        .I1(\axi_rdata_reg[21] [20]),
        .O(\valid_bit_cnt[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hAAAABAABAAAAAAAA)) 
    \valid_bit_cnt[3]_i_3 
       (.I0(\valid_bit_cnt[3]_i_5_n_0 ),
        .I1(\valid_bit_cnt[3]_i_6_n_0 ),
        .I2(valid_bit_cnt[3]),
        .I3(\valid_bit_cnt[3]_i_2_n_0 ),
        .I4(\valid_bit_cnt[3]_i_7_n_0 ),
        .I5(\valid_bit_cnt[4]_i_6_n_0 ),
        .O(\valid_bit_cnt[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h5F77A0775F88A088)) 
    \valid_bit_cnt[3]_i_4 
       (.I0(\valid_bit_cnt[3]_i_8_n_0 ),
        .I1(\valid_bit_cnt[4]_i_5_n_0 ),
        .I2(valid_bit_cnt[2]),
        .I3(\valid_bit_cnt[4]_i_6_n_0 ),
        .I4(valid_bit_cnt[3]),
        .I5(\valid_bit_cnt[3]_i_2_n_0 ),
        .O(\valid_bit_cnt[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h4454)) 
    \valid_bit_cnt[3]_i_5 
       (.I0(valid_bit_cnt[4]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [19]),
        .I3(valid_bit_cnt[3]),
        .O(\valid_bit_cnt[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hBBB0BBB0BBB0B000)) 
    \valid_bit_cnt[3]_i_6 
       (.I0(valid_bit_cnt[2]),
        .I1(\valid_bit_cnt[4]_i_5_n_0 ),
        .I2(\valid_bit_cnt[1]_i_3_n_0 ),
        .I3(valid_bit_cnt[1]),
        .I4(\valid_bit_cnt[0]_i_2_n_0 ),
        .I5(valid_bit_cnt[0]),
        .O(\valid_bit_cnt[3]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h8A)) 
    \valid_bit_cnt[3]_i_7 
       (.I0(valid_bit_cnt[2]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(\axi_rdata_reg[21] [18]),
        .O(\valid_bit_cnt[3]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hCC050005)) 
    \valid_bit_cnt[3]_i_8 
       (.I0(\valid_bit_cnt[1]_i_3_n_0 ),
        .I1(valid_bit_cnt[1]),
        .I2(\valid_bit_cnt[0]_i_2_n_0 ),
        .I3(\valid_bit_cnt[4]_i_6_n_0 ),
        .I4(valid_bit_cnt[0]),
        .O(\valid_bit_cnt[3]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hAEFF)) 
    \valid_bit_cnt[4]_i_1 
       (.I0(window_reg),
        .I1(Q[1]),
        .I2(prev_soft_clear),
        .I3(s00_axi_aresetn),
        .O(\valid_bit_cnt[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \valid_bit_cnt[4]_i_10 
       (.I0(\axi_rdata_reg[21] [20]),
        .I1(\axi_rdata_reg[21] [18]),
        .I2(valid_bit_cnt[2]),
        .O(\valid_bit_cnt[4]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAA80A080AA800080)) 
    \valid_bit_cnt[4]_i_2 
       (.I0(match_found_i_2_n_0),
        .I1(Q[2]),
        .I2(\axi_rdata_reg[21] [20]),
        .I3(\valid_bit_cnt[4]_i_3_n_0 ),
        .I4(\valid_bit_cnt[4]_i_4_n_0 ),
        .I5(valid_bit_cnt[4]),
        .O(valid_bit_cnt__0[4]));
  LUT6 #(
    .INIT(64'hFFBAFFBAFFBAFFFF)) 
    \valid_bit_cnt[4]_i_3 
       (.I0(\last_match_win[15]_i_6_n_0 ),
        .I1(\valid_bit_cnt[4]_i_4_n_0 ),
        .I2(\last_match_win[15]_i_5_n_0 ),
        .I3(\last_match_win[15]_i_4_n_0 ),
        .I4(\valid_bit_cnt[4]_i_5_n_0 ),
        .I5(\valid_bit_cnt[2]_i_2_n_0 ),
        .O(\valid_bit_cnt[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00000000F0220000)) 
    \valid_bit_cnt[4]_i_4 
       (.I0(\axi_rdata_reg[21] [19]),
        .I1(\axi_rdata_reg[21] [20]),
        .I2(valid_bit_cnt[3]),
        .I3(\valid_bit_cnt[4]_i_6_n_0 ),
        .I4(\valid_bit_cnt[3]_i_3_n_0 ),
        .I5(\valid_bit_cnt[4]_i_7_n_0 ),
        .O(\valid_bit_cnt[4]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h2)) 
    \valid_bit_cnt[4]_i_5 
       (.I0(\axi_rdata_reg[21] [18]),
        .I1(\axi_rdata_reg[21] [20]),
        .O(\valid_bit_cnt[4]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBAAABABBB)) 
    \valid_bit_cnt[4]_i_6 
       (.I0(\valid_bit_cnt[3]_i_5_n_0 ),
        .I1(\valid_bit_cnt[4]_i_8_n_0 ),
        .I2(\valid_bit_cnt[4]_i_9_n_0 ),
        .I3(valid_bit_cnt[1]),
        .I4(\valid_bit_cnt[1]_i_3_n_0 ),
        .I5(\valid_bit_cnt[4]_i_10_n_0 ),
        .O(\valid_bit_cnt[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hF5FFFFFFF5FFF3F3)) 
    \valid_bit_cnt[4]_i_7 
       (.I0(valid_bit_cnt[2]),
        .I1(\valid_bit_cnt[4]_i_5_n_0 ),
        .I2(\valid_bit_cnt[0]_i_3_n_0 ),
        .I3(valid_bit_cnt[1]),
        .I4(\valid_bit_cnt[4]_i_6_n_0 ),
        .I5(\valid_bit_cnt[1]_i_3_n_0 ),
        .O(\valid_bit_cnt[4]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFCFFFCFFFC44FCF4)) 
    \valid_bit_cnt[4]_i_8 
       (.I0(\axi_rdata_reg[21] [19]),
        .I1(valid_bit_cnt[3]),
        .I2(valid_bit_cnt[2]),
        .I3(\axi_rdata_reg[21] [20]),
        .I4(\axi_rdata_reg[21] [18]),
        .I5(valid_bit_cnt[4]),
        .O(\valid_bit_cnt[4]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT3 #(
    .INIT(8'hA2)) 
    \valid_bit_cnt[4]_i_9 
       (.I0(valid_bit_cnt[0]),
        .I1(\axi_rdata_reg[21] [16]),
        .I2(\axi_rdata_reg[21] [20]),
        .O(\valid_bit_cnt[4]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \valid_bit_cnt_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\valid_bit_cnt[4]_i_1_n_0 ),
        .D(valid_bit_cnt__0[0]),
        .Q(valid_bit_cnt[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \valid_bit_cnt_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\valid_bit_cnt[4]_i_1_n_0 ),
        .D(valid_bit_cnt__0[1]),
        .Q(valid_bit_cnt[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \valid_bit_cnt_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\valid_bit_cnt[4]_i_1_n_0 ),
        .D(valid_bit_cnt__0[2]),
        .Q(valid_bit_cnt[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \valid_bit_cnt_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\valid_bit_cnt[4]_i_1_n_0 ),
        .D(valid_bit_cnt__0[3]),
        .Q(valid_bit_cnt[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \valid_bit_cnt_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\valid_bit_cnt[4]_i_1_n_0 ),
        .D(valid_bit_cnt__0[4]),
        .Q(valid_bit_cnt[4]),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \window_reg[0]_i_1 
       (.I0(\window_reg_reg[0]_i_2_n_0 ),
        .I1(\window_reg_reg[0]_i_3_n_0 ),
        .I2(tx_idx_reg[4]),
        .I3(\window_reg_reg[0]_i_4_n_0 ),
        .I4(tx_idx_reg[3]),
        .I5(\window_reg_reg[0]_i_5_n_0 ),
        .O(next_window));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \window_reg[0]_i_10 
       (.I0(\stream_buf_reg_n_0_[11] ),
        .I1(\stream_buf_reg_n_0_[10] ),
        .I2(tx_idx_reg[1]),
        .I3(\stream_buf_reg_n_0_[9] ),
        .I4(tx_idx_reg[0]),
        .I5(\stream_buf_reg_n_0_[8] ),
        .O(\window_reg[0]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \window_reg[0]_i_11 
       (.I0(\stream_buf_reg_n_0_[15] ),
        .I1(\stream_buf_reg_n_0_[14] ),
        .I2(tx_idx_reg[1]),
        .I3(\stream_buf_reg_n_0_[13] ),
        .I4(tx_idx_reg[0]),
        .I5(\stream_buf_reg_n_0_[12] ),
        .O(\window_reg[0]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \window_reg[0]_i_12 
       (.I0(\stream_buf_reg_n_0_[3] ),
        .I1(\stream_buf_reg_n_0_[2] ),
        .I2(tx_idx_reg[1]),
        .I3(\stream_buf_reg_n_0_[1] ),
        .I4(tx_idx_reg[0]),
        .I5(\stream_buf_reg_n_0_[0] ),
        .O(\window_reg[0]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \window_reg[0]_i_13 
       (.I0(\stream_buf_reg_n_0_[7] ),
        .I1(\stream_buf_reg_n_0_[6] ),
        .I2(tx_idx_reg[1]),
        .I3(\stream_buf_reg_n_0_[5] ),
        .I4(tx_idx_reg[0]),
        .I5(\stream_buf_reg_n_0_[4] ),
        .O(\window_reg[0]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \window_reg[0]_i_6 
       (.I0(\stream_buf_reg_n_0_[27] ),
        .I1(\stream_buf_reg_n_0_[26] ),
        .I2(tx_idx_reg[1]),
        .I3(\stream_buf_reg_n_0_[25] ),
        .I4(tx_idx_reg[0]),
        .I5(\stream_buf_reg_n_0_[24] ),
        .O(\window_reg[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \window_reg[0]_i_7 
       (.I0(\stream_buf_reg_n_0_[31] ),
        .I1(\stream_buf_reg_n_0_[30] ),
        .I2(tx_idx_reg[1]),
        .I3(\stream_buf_reg_n_0_[29] ),
        .I4(tx_idx_reg[0]),
        .I5(\stream_buf_reg_n_0_[28] ),
        .O(\window_reg[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \window_reg[0]_i_8 
       (.I0(\stream_buf_reg_n_0_[19] ),
        .I1(\stream_buf_reg_n_0_[18] ),
        .I2(tx_idx_reg[1]),
        .I3(\stream_buf_reg_n_0_[17] ),
        .I4(tx_idx_reg[0]),
        .I5(\stream_buf_reg_n_0_[16] ),
        .O(\window_reg[0]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'hAFA0CFCFAFA0C0C0)) 
    \window_reg[0]_i_9 
       (.I0(\stream_buf_reg_n_0_[23] ),
        .I1(\stream_buf_reg_n_0_[22] ),
        .I2(tx_idx_reg[1]),
        .I3(\stream_buf_reg_n_0_[21] ),
        .I4(tx_idx_reg[0]),
        .I5(\stream_buf_reg_n_0_[20] ),
        .O(\window_reg[0]_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000D00000)) 
    \window_reg[15]_i_1 
       (.I0(Q[1]),
        .I1(prev_soft_clear),
        .I2(Q[0]),
        .I3(\curr_state_reg_n_0_[0] ),
        .I4(\curr_state_reg_n_0_[1] ),
        .I5(\curr_state_reg_n_0_[2] ),
        .O(window_reg));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[0] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(next_window),
        .Q(core_window_dbg[0]),
        .R(match_cnt));
  MUXF7 \window_reg_reg[0]_i_2 
       (.I0(\window_reg[0]_i_6_n_0 ),
        .I1(\window_reg[0]_i_7_n_0 ),
        .O(\window_reg_reg[0]_i_2_n_0 ),
        .S(tx_idx_reg[2]));
  MUXF7 \window_reg_reg[0]_i_3 
       (.I0(\window_reg[0]_i_8_n_0 ),
        .I1(\window_reg[0]_i_9_n_0 ),
        .O(\window_reg_reg[0]_i_3_n_0 ),
        .S(tx_idx_reg[2]));
  MUXF7 \window_reg_reg[0]_i_4 
       (.I0(\window_reg[0]_i_10_n_0 ),
        .I1(\window_reg[0]_i_11_n_0 ),
        .O(\window_reg_reg[0]_i_4_n_0 ),
        .S(tx_idx_reg[2]));
  MUXF7 \window_reg_reg[0]_i_5 
       (.I0(\window_reg[0]_i_12_n_0 ),
        .I1(\window_reg[0]_i_13_n_0 ),
        .O(\window_reg_reg[0]_i_5_n_0 ),
        .S(tx_idx_reg[2]));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[10] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[9]),
        .Q(core_window_dbg[10]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[11] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[10]),
        .Q(core_window_dbg[11]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[12] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[11]),
        .Q(core_window_dbg[12]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[13] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[12]),
        .Q(core_window_dbg[13]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[14] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[13]),
        .Q(core_window_dbg[14]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[15] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[14]),
        .Q(data5[15]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[1] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[0]),
        .Q(core_window_dbg[1]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[2] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[1]),
        .Q(core_window_dbg[2]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[3] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[2]),
        .Q(core_window_dbg[3]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[4] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[3]),
        .Q(core_window_dbg[4]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[5] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[4]),
        .Q(core_window_dbg[5]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[6] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[5]),
        .Q(core_window_dbg[6]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[7] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[6]),
        .Q(core_window_dbg[7]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[8] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[7]),
        .Q(core_window_dbg[8]),
        .R(match_cnt));
  FDRE #(
    .INIT(1'b0)) 
    \window_reg_reg[9] 
       (.C(s00_axi_aclk),
        .CE(window_reg),
        .D(core_window_dbg[8]),
        .Q(core_window_dbg[9]),
        .R(match_cnt));
endmodule

(* ORIG_REF_NAME = "seqdetect_ip" *) 
module design_de_70_seqdetect_ip_0_0_seqdetect_ip
   (s00_axi_rdata,
    match_led,
    s00_axi_arready,
    s00_axi_rvalid,
    s00_axi_wready,
    s00_axi_bvalid,
    s00_axi_aresetn,
    s00_axi_bready,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_aclk,
    s00_axi_rready,
    s00_axi_arvalid,
    s00_axi_wdata,
    s00_axi_araddr,
    s00_axi_awaddr,
    s00_axi_wstrb);
  output [31:0]s00_axi_rdata;
  output match_led;
  output s00_axi_arready;
  output s00_axi_rvalid;
  output s00_axi_wready;
  output s00_axi_bvalid;
  input s00_axi_aresetn;
  input s00_axi_bready;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input s00_axi_aclk;
  input s00_axi_rready;
  input s00_axi_arvalid;
  input [31:0]s00_axi_wdata;
  input [2:0]s00_axi_araddr;
  input [2:0]s00_axi_awaddr;
  input [3:0]s00_axi_wstrb;

  wire match_led;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;

  design_de_70_seqdetect_ip_0_0_seqdetect_ip_slave_lite_v1_0_S00_AXI seqdetect_ip_slave_lite_v1_0_S00_AXI_inst
       (.match_led(match_led),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_araddr(s00_axi_araddr),
        .s00_axi_aresetn(s00_axi_aresetn),
        .s00_axi_arready(s00_axi_arready),
        .s00_axi_arvalid(s00_axi_arvalid),
        .s00_axi_awaddr(s00_axi_awaddr),
        .s00_axi_awvalid(s00_axi_awvalid),
        .s00_axi_bready(s00_axi_bready),
        .s00_axi_bvalid(s00_axi_bvalid),
        .s00_axi_rdata(s00_axi_rdata),
        .s00_axi_rready(s00_axi_rready),
        .s00_axi_rvalid(s00_axi_rvalid),
        .s00_axi_wdata(s00_axi_wdata),
        .s00_axi_wready(s00_axi_wready),
        .s00_axi_wstrb(s00_axi_wstrb),
        .s00_axi_wvalid(s00_axi_wvalid));
endmodule

(* ORIG_REF_NAME = "seqdetect_ip_slave_lite_v1_0_S00_AXI" *) 
module design_de_70_seqdetect_ip_0_0_seqdetect_ip_slave_lite_v1_0_S00_AXI
   (s00_axi_rdata,
    match_led,
    s00_axi_arready,
    s00_axi_rvalid,
    s00_axi_wready,
    s00_axi_bvalid,
    s00_axi_aresetn,
    s00_axi_bready,
    s00_axi_wvalid,
    s00_axi_awvalid,
    s00_axi_aclk,
    s00_axi_rready,
    s00_axi_arvalid,
    s00_axi_wdata,
    s00_axi_araddr,
    s00_axi_awaddr,
    s00_axi_wstrb);
  output [31:0]s00_axi_rdata;
  output match_led;
  output s00_axi_arready;
  output s00_axi_rvalid;
  output s00_axi_wready;
  output s00_axi_bvalid;
  input s00_axi_aresetn;
  input s00_axi_bready;
  input s00_axi_wvalid;
  input s00_axi_awvalid;
  input s00_axi_aclk;
  input s00_axi_rready;
  input s00_axi_arvalid;
  input [31:0]s00_axi_wdata;
  input [2:0]s00_axi_araddr;
  input [2:0]s00_axi_awaddr;
  input [3:0]s00_axi_wstrb;

  wire \FSM_onehot_state_read[0]_i_1_n_0 ;
  wire \FSM_onehot_state_read[1]_i_1_n_0 ;
  wire \FSM_onehot_state_read[2]_i_1_n_0 ;
  wire \FSM_onehot_state_read_reg_n_0_[0] ;
  wire \FSM_onehot_state_read_reg_n_0_[2] ;
  wire \FSM_onehot_state_write[0]_i_1_n_0 ;
  wire \FSM_onehot_state_write[1]_i_1_n_0 ;
  wire \FSM_onehot_state_write[2]_i_1_n_0 ;
  wire \FSM_onehot_state_write_reg_n_0_[0] ;
  wire \FSM_onehot_state_write_reg_n_0_[2] ;
  wire \axi_araddr[2]_i_1_n_0 ;
  wire \axi_araddr[3]_i_1_n_0 ;
  wire \axi_araddr[4]_i_1_n_0 ;
  wire axi_arready_i_1_n_0;
  wire axi_awready_i_2_n_0;
  wire axi_bvalid;
  wire axi_bvalid_i_1_n_0;
  wire axi_rdata;
  wire \axi_rdata[13]_i_2_n_0 ;
  wire \axi_rdata[14]_i_2_n_0 ;
  wire \axi_rdata[15]_i_2_n_0 ;
  wire \axi_rdata[1]_i_3_n_0 ;
  wire \axi_rdata[22]_i_2_n_0 ;
  wire \axi_rdata[23]_i_2_n_0 ;
  wire \axi_rdata[24]_i_2_n_0 ;
  wire \axi_rdata[25]_i_2_n_0 ;
  wire \axi_rdata[26]_i_2_n_0 ;
  wire \axi_rdata[27]_i_2_n_0 ;
  wire \axi_rdata[28]_i_2_n_0 ;
  wire \axi_rdata[29]_i_2_n_0 ;
  wire \axi_rdata[30]_i_2_n_0 ;
  wire \axi_rdata[31]_i_2_n_0 ;
  wire \axi_rdata[5]_i_2_n_0 ;
  wire \axi_rdata[6]_i_2_n_0 ;
  wire \axi_rdata[7]_i_2_n_0 ;
  wire axi_rvalid_i_1_n_0;
  wire match_led;
  wire [4:0]raw_pat_len;
  wire [31:0]reg_data_out;
  wire s00_axi_aclk;
  wire [2:0]s00_axi_araddr;
  wire s00_axi_aresetn;
  wire s00_axi_arready;
  wire s00_axi_arvalid;
  wire [2:0]s00_axi_awaddr;
  wire s00_axi_awvalid;
  wire s00_axi_bready;
  wire s00_axi_bvalid;
  wire [31:0]s00_axi_rdata;
  wire s00_axi_rready;
  wire s00_axi_rvalid;
  wire [31:0]s00_axi_wdata;
  wire s00_axi_wready;
  wire [3:0]s00_axi_wstrb;
  wire s00_axi_wvalid;
  wire [2:0]sel0;
  wire [31:2]slv_reg0;
  wire \slv_reg0[15]_i_1_n_0 ;
  wire \slv_reg0[23]_i_1_n_0 ;
  wire \slv_reg0[31]_i_1_n_0 ;
  wire \slv_reg0[7]_i_1_n_0 ;
  wire \slv_reg0_reg_n_0_[0] ;
  wire \slv_reg0_reg_n_0_[10] ;
  wire \slv_reg0_reg_n_0_[11] ;
  wire \slv_reg0_reg_n_0_[12] ;
  wire \slv_reg0_reg_n_0_[13] ;
  wire \slv_reg0_reg_n_0_[1] ;
  wire \slv_reg0_reg_n_0_[3] ;
  wire \slv_reg0_reg_n_0_[4] ;
  wire \slv_reg0_reg_n_0_[5] ;
  wire \slv_reg0_reg_n_0_[8] ;
  wire \slv_reg0_reg_n_0_[9] ;
  wire \slv_reg1[15]_i_1_n_0 ;
  wire \slv_reg1[23]_i_1_n_0 ;
  wire \slv_reg1[31]_i_1_n_0 ;
  wire \slv_reg1[7]_i_1_n_0 ;
  wire \slv_reg1_reg_n_0_[0] ;
  wire \slv_reg1_reg_n_0_[10] ;
  wire \slv_reg1_reg_n_0_[11] ;
  wire \slv_reg1_reg_n_0_[12] ;
  wire \slv_reg1_reg_n_0_[13] ;
  wire \slv_reg1_reg_n_0_[14] ;
  wire \slv_reg1_reg_n_0_[15] ;
  wire \slv_reg1_reg_n_0_[1] ;
  wire \slv_reg1_reg_n_0_[21] ;
  wire \slv_reg1_reg_n_0_[22] ;
  wire \slv_reg1_reg_n_0_[23] ;
  wire \slv_reg1_reg_n_0_[24] ;
  wire \slv_reg1_reg_n_0_[25] ;
  wire \slv_reg1_reg_n_0_[26] ;
  wire \slv_reg1_reg_n_0_[27] ;
  wire \slv_reg1_reg_n_0_[28] ;
  wire \slv_reg1_reg_n_0_[29] ;
  wire \slv_reg1_reg_n_0_[2] ;
  wire \slv_reg1_reg_n_0_[30] ;
  wire \slv_reg1_reg_n_0_[31] ;
  wire \slv_reg1_reg_n_0_[3] ;
  wire \slv_reg1_reg_n_0_[4] ;
  wire \slv_reg1_reg_n_0_[5] ;
  wire \slv_reg1_reg_n_0_[6] ;
  wire \slv_reg1_reg_n_0_[7] ;
  wire \slv_reg1_reg_n_0_[8] ;
  wire \slv_reg1_reg_n_0_[9] ;
  wire [31:0]slv_reg2;
  wire \slv_reg2[15]_i_1_n_0 ;
  wire \slv_reg2[23]_i_1_n_0 ;
  wire \slv_reg2[31]_i_1_n_0 ;
  wire \slv_reg2[7]_i_1_n_0 ;
  wire u_seqdetect_core_n_0;

  LUT5 #(
    .INIT(32'hCCC8DDC8)) 
    \FSM_onehot_state_read[0]_i_1 
       (.I0(axi_rdata),
        .I1(\FSM_onehot_state_read_reg_n_0_[2] ),
        .I2(s00_axi_rready),
        .I3(\FSM_onehot_state_read_reg_n_0_[0] ),
        .I4(s00_axi_arvalid),
        .O(\FSM_onehot_state_read[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'hFF00EA00)) 
    \FSM_onehot_state_read[1]_i_1 
       (.I0(axi_rdata),
        .I1(\FSM_onehot_state_read_reg_n_0_[2] ),
        .I2(s00_axi_rready),
        .I3(\FSM_onehot_state_read_reg_n_0_[0] ),
        .I4(s00_axi_arvalid),
        .O(\FSM_onehot_state_read[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'hAAAEAEAE)) 
    \FSM_onehot_state_read[2]_i_1 
       (.I0(axi_rdata),
        .I1(\FSM_onehot_state_read_reg_n_0_[2] ),
        .I2(s00_axi_rready),
        .I3(\FSM_onehot_state_read_reg_n_0_[0] ),
        .I4(s00_axi_arvalid),
        .O(\FSM_onehot_state_read[2]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "rd_idle:001,rd_exec:010,rd_data:100," *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_read_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state_read[0]_i_1_n_0 ),
        .Q(\FSM_onehot_state_read_reg_n_0_[0] ),
        .S(u_seqdetect_core_n_0));
  (* FSM_ENCODED_STATES = "rd_idle:001,rd_exec:010,rd_data:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_read_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state_read[1]_i_1_n_0 ),
        .Q(axi_rdata),
        .R(u_seqdetect_core_n_0));
  (* FSM_ENCODED_STATES = "rd_idle:001,rd_exec:010,rd_data:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_read_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state_read[2]_i_1_n_0 ),
        .Q(\FSM_onehot_state_read_reg_n_0_[2] ),
        .R(u_seqdetect_core_n_0));
  LUT6 #(
    .INIT(64'hCCC8DDC8DDC8DDC8)) 
    \FSM_onehot_state_write[0]_i_1 
       (.I0(axi_bvalid),
        .I1(\FSM_onehot_state_write_reg_n_0_[2] ),
        .I2(s00_axi_bready),
        .I3(\FSM_onehot_state_write_reg_n_0_[0] ),
        .I4(s00_axi_wvalid),
        .I5(s00_axi_awvalid),
        .O(\FSM_onehot_state_write[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFF00EA00EA00EA00)) 
    \FSM_onehot_state_write[1]_i_1 
       (.I0(axi_bvalid),
        .I1(\FSM_onehot_state_write_reg_n_0_[2] ),
        .I2(s00_axi_bready),
        .I3(\FSM_onehot_state_write_reg_n_0_[0] ),
        .I4(s00_axi_wvalid),
        .I5(s00_axi_awvalid),
        .O(\FSM_onehot_state_write[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAEAEAEAEAEAEAE)) 
    \FSM_onehot_state_write[2]_i_1 
       (.I0(axi_bvalid),
        .I1(\FSM_onehot_state_write_reg_n_0_[2] ),
        .I2(s00_axi_bready),
        .I3(\FSM_onehot_state_write_reg_n_0_[0] ),
        .I4(s00_axi_wvalid),
        .I5(s00_axi_awvalid),
        .O(\FSM_onehot_state_write[2]_i_1_n_0 ));
  (* FSM_ENCODED_STATES = "wr_idle:001,wr_exec:010,wr_resp:100," *) 
  FDSE #(
    .INIT(1'b1)) 
    \FSM_onehot_state_write_reg[0] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state_write[0]_i_1_n_0 ),
        .Q(\FSM_onehot_state_write_reg_n_0_[0] ),
        .S(u_seqdetect_core_n_0));
  (* FSM_ENCODED_STATES = "wr_idle:001,wr_exec:010,wr_resp:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_write_reg[1] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state_write[1]_i_1_n_0 ),
        .Q(axi_bvalid),
        .R(u_seqdetect_core_n_0));
  (* FSM_ENCODED_STATES = "wr_idle:001,wr_exec:010,wr_resp:100," *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_onehot_state_write_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\FSM_onehot_state_write[2]_i_1_n_0 ),
        .Q(\FSM_onehot_state_write_reg_n_0_[2] ),
        .R(u_seqdetect_core_n_0));
  LUT4 #(
    .INIT(16'hBF80)) 
    \axi_araddr[2]_i_1 
       (.I0(s00_axi_araddr[0]),
        .I1(\FSM_onehot_state_read_reg_n_0_[0] ),
        .I2(s00_axi_arvalid),
        .I3(sel0[0]),
        .O(\axi_araddr[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \axi_araddr[3]_i_1 
       (.I0(s00_axi_araddr[1]),
        .I1(\FSM_onehot_state_read_reg_n_0_[0] ),
        .I2(s00_axi_arvalid),
        .I3(sel0[1]),
        .O(\axi_araddr[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hBF80)) 
    \axi_araddr[4]_i_1 
       (.I0(s00_axi_araddr[2]),
        .I1(\FSM_onehot_state_read_reg_n_0_[0] ),
        .I2(s00_axi_arvalid),
        .I3(sel0[2]),
        .O(\axi_araddr[4]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \axi_araddr_reg[2] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[2]_i_1_n_0 ),
        .Q(sel0[0]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_araddr_reg[3] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[3]_i_1_n_0 ),
        .Q(sel0[1]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_araddr_reg[4] 
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(\axi_araddr[4]_i_1_n_0 ),
        .Q(sel0[2]),
        .R(u_seqdetect_core_n_0));
  LUT4 #(
    .INIT(16'h8B88)) 
    axi_arready_i_1
       (.I0(s00_axi_arvalid),
        .I1(\FSM_onehot_state_read_reg_n_0_[0] ),
        .I2(axi_rdata),
        .I3(s00_axi_arready),
        .O(axi_arready_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_arready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_arready_i_1_n_0),
        .Q(s00_axi_arready),
        .R(u_seqdetect_core_n_0));
  LUT5 #(
    .INIT(32'h808F8080)) 
    axi_awready_i_2
       (.I0(s00_axi_wvalid),
        .I1(s00_axi_awvalid),
        .I2(\FSM_onehot_state_write_reg_n_0_[0] ),
        .I3(axi_bvalid),
        .I4(s00_axi_wready),
        .O(axi_awready_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_awready_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_awready_i_2_n_0),
        .Q(s00_axi_wready),
        .R(u_seqdetect_core_n_0));
  LUT5 #(
    .INIT(32'hFF15FF00)) 
    axi_bvalid_i_1
       (.I0(\FSM_onehot_state_write_reg_n_0_[0] ),
        .I1(\FSM_onehot_state_write_reg_n_0_[2] ),
        .I2(s00_axi_bready),
        .I3(axi_bvalid),
        .I4(s00_axi_bvalid),
        .O(axi_bvalid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_bvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_bvalid_i_1_n_0),
        .Q(s00_axi_bvalid),
        .R(u_seqdetect_core_n_0));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[13]_i_2 
       (.I0(\slv_reg0_reg_n_0_[13] ),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[13] ),
        .I3(sel0[1]),
        .I4(slv_reg2[13]),
        .I5(sel0[2]),
        .O(\axi_rdata[13]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[14]_i_2 
       (.I0(slv_reg0[14]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[14] ),
        .I3(sel0[1]),
        .I4(slv_reg2[14]),
        .I5(sel0[2]),
        .O(\axi_rdata[14]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[15]_i_2 
       (.I0(slv_reg0[15]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[15] ),
        .I3(sel0[1]),
        .I4(slv_reg2[15]),
        .I5(sel0[2]),
        .O(\axi_rdata[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAABABF)) 
    \axi_rdata[1]_i_3 
       (.I0(sel0[2]),
        .I1(\slv_reg1_reg_n_0_[1] ),
        .I2(sel0[0]),
        .I3(\slv_reg0_reg_n_0_[1] ),
        .I4(sel0[1]),
        .O(\axi_rdata[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[22]_i_2 
       (.I0(slv_reg0[22]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[22] ),
        .I3(sel0[1]),
        .I4(slv_reg2[22]),
        .I5(sel0[2]),
        .O(\axi_rdata[22]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[23]_i_2 
       (.I0(slv_reg0[23]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[23] ),
        .I3(sel0[1]),
        .I4(slv_reg2[23]),
        .I5(sel0[2]),
        .O(\axi_rdata[23]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[24]_i_2 
       (.I0(slv_reg0[24]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[24] ),
        .I3(sel0[1]),
        .I4(slv_reg2[24]),
        .I5(sel0[2]),
        .O(\axi_rdata[24]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[25]_i_2 
       (.I0(slv_reg0[25]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[25] ),
        .I3(sel0[1]),
        .I4(slv_reg2[25]),
        .I5(sel0[2]),
        .O(\axi_rdata[25]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[26]_i_2 
       (.I0(slv_reg0[26]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[26] ),
        .I3(sel0[1]),
        .I4(slv_reg2[26]),
        .I5(sel0[2]),
        .O(\axi_rdata[26]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[27]_i_2 
       (.I0(slv_reg0[27]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[27] ),
        .I3(sel0[1]),
        .I4(slv_reg2[27]),
        .I5(sel0[2]),
        .O(\axi_rdata[27]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[28]_i_2 
       (.I0(slv_reg0[28]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[28] ),
        .I3(sel0[1]),
        .I4(slv_reg2[28]),
        .I5(sel0[2]),
        .O(\axi_rdata[28]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[29]_i_2 
       (.I0(slv_reg0[29]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[29] ),
        .I3(sel0[1]),
        .I4(slv_reg2[29]),
        .I5(sel0[2]),
        .O(\axi_rdata[29]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[30]_i_2 
       (.I0(slv_reg0[30]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[30] ),
        .I3(sel0[1]),
        .I4(slv_reg2[30]),
        .I5(sel0[2]),
        .O(\axi_rdata[30]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[31]_i_2 
       (.I0(slv_reg0[31]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[31] ),
        .I3(sel0[1]),
        .I4(slv_reg2[31]),
        .I5(sel0[2]),
        .O(\axi_rdata[31]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[5]_i_2 
       (.I0(\slv_reg0_reg_n_0_[5] ),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[5] ),
        .I3(sel0[1]),
        .I4(slv_reg2[5]),
        .I5(sel0[2]),
        .O(\axi_rdata[5]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[6]_i_2 
       (.I0(slv_reg0[6]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[6] ),
        .I3(sel0[1]),
        .I4(slv_reg2[6]),
        .I5(sel0[2]),
        .O(\axi_rdata[6]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000033E200E2)) 
    \axi_rdata[7]_i_2 
       (.I0(slv_reg0[7]),
        .I1(sel0[0]),
        .I2(\slv_reg1_reg_n_0_[7] ),
        .I3(sel0[1]),
        .I4(slv_reg2[7]),
        .I5(sel0[2]),
        .O(\axi_rdata[7]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[0] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[0]),
        .Q(s00_axi_rdata[0]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[10] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[10]),
        .Q(s00_axi_rdata[10]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[11] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[11]),
        .Q(s00_axi_rdata[11]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[12] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[12]),
        .Q(s00_axi_rdata[12]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[13] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[13]),
        .Q(s00_axi_rdata[13]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[14] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[14]),
        .Q(s00_axi_rdata[14]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[15] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[15]),
        .Q(s00_axi_rdata[15]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[16] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[16]),
        .Q(s00_axi_rdata[16]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[17] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[17]),
        .Q(s00_axi_rdata[17]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[18] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[18]),
        .Q(s00_axi_rdata[18]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[19] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[19]),
        .Q(s00_axi_rdata[19]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[1] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[1]),
        .Q(s00_axi_rdata[1]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[20] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[20]),
        .Q(s00_axi_rdata[20]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[21] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[21]),
        .Q(s00_axi_rdata[21]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[22] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[22]),
        .Q(s00_axi_rdata[22]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[23] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[23]),
        .Q(s00_axi_rdata[23]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[24] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[24]),
        .Q(s00_axi_rdata[24]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[25] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[25]),
        .Q(s00_axi_rdata[25]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[26] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[26]),
        .Q(s00_axi_rdata[26]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[27] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[27]),
        .Q(s00_axi_rdata[27]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[28] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[28]),
        .Q(s00_axi_rdata[28]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[29] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[29]),
        .Q(s00_axi_rdata[29]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[2] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[2]),
        .Q(s00_axi_rdata[2]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[30] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[30]),
        .Q(s00_axi_rdata[30]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[31] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[31]),
        .Q(s00_axi_rdata[31]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[3] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[3]),
        .Q(s00_axi_rdata[3]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[4] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[4]),
        .Q(s00_axi_rdata[4]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[5] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[5]),
        .Q(s00_axi_rdata[5]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[6] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[6]),
        .Q(s00_axi_rdata[6]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[7] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[7]),
        .Q(s00_axi_rdata[7]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[8] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[8]),
        .Q(s00_axi_rdata[8]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \axi_rdata_reg[9] 
       (.C(s00_axi_aclk),
        .CE(axi_rdata),
        .D(reg_data_out[9]),
        .Q(s00_axi_rdata[9]),
        .R(u_seqdetect_core_n_0));
  LUT5 #(
    .INIT(32'hFF15FF00)) 
    axi_rvalid_i_1
       (.I0(\FSM_onehot_state_read_reg_n_0_[0] ),
        .I1(\FSM_onehot_state_read_reg_n_0_[2] ),
        .I2(s00_axi_rready),
        .I3(axi_rdata),
        .I4(s00_axi_rvalid),
        .O(axi_rvalid_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    axi_rvalid_reg
       (.C(s00_axi_aclk),
        .CE(1'b1),
        .D(axi_rvalid_i_1_n_0),
        .Q(s00_axi_rvalid),
        .R(u_seqdetect_core_n_0));
  LUT5 #(
    .INIT(32'h00000020)) 
    \slv_reg0[15]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_wstrb[1]),
        .I3(s00_axi_awaddr[0]),
        .I4(s00_axi_awaddr[1]),
        .O(\slv_reg0[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000020)) 
    \slv_reg0[23]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_wstrb[2]),
        .I3(s00_axi_awaddr[0]),
        .I4(s00_axi_awaddr[1]),
        .O(\slv_reg0[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000020)) 
    \slv_reg0[31]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_wstrb[3]),
        .I3(s00_axi_awaddr[0]),
        .I4(s00_axi_awaddr[1]),
        .O(\slv_reg0[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h00000020)) 
    \slv_reg0[7]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_wstrb[0]),
        .I3(s00_axi_awaddr[0]),
        .I4(s00_axi_awaddr[1]),
        .O(\slv_reg0[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(\slv_reg0_reg_n_0_[0] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(\slv_reg0_reg_n_0_[10] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(\slv_reg0_reg_n_0_[11] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(\slv_reg0_reg_n_0_[12] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(\slv_reg0_reg_n_0_[13] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(slv_reg0[14]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(slv_reg0[15]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(s00_axi_wdata[16]),
        .Q(slv_reg0[16]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(s00_axi_wdata[17]),
        .Q(slv_reg0[17]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(s00_axi_wdata[18]),
        .Q(slv_reg0[18]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(s00_axi_wdata[19]),
        .Q(slv_reg0[19]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(\slv_reg0_reg_n_0_[1] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(s00_axi_wdata[20]),
        .Q(slv_reg0[20]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(s00_axi_wdata[21]),
        .Q(slv_reg0[21]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(s00_axi_wdata[22]),
        .Q(slv_reg0[22]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[23]_i_1_n_0 ),
        .D(s00_axi_wdata[23]),
        .Q(slv_reg0[23]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(s00_axi_wdata[24]),
        .Q(slv_reg0[24]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(s00_axi_wdata[25]),
        .Q(slv_reg0[25]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(s00_axi_wdata[26]),
        .Q(slv_reg0[26]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(s00_axi_wdata[27]),
        .Q(slv_reg0[27]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(s00_axi_wdata[28]),
        .Q(slv_reg0[28]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(s00_axi_wdata[29]),
        .Q(slv_reg0[29]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(slv_reg0[2]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(s00_axi_wdata[30]),
        .Q(slv_reg0[30]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[31]_i_1_n_0 ),
        .D(s00_axi_wdata[31]),
        .Q(slv_reg0[31]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(\slv_reg0_reg_n_0_[3] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(\slv_reg0_reg_n_0_[4] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(\slv_reg0_reg_n_0_[5] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(slv_reg0[6]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(slv_reg0[7]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(\slv_reg0_reg_n_0_[8] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg0_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg0[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(\slv_reg0_reg_n_0_[9] ),
        .R(u_seqdetect_core_n_0));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[15]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_awaddr[1]),
        .I3(s00_axi_awaddr[0]),
        .I4(s00_axi_wstrb[1]),
        .O(\slv_reg1[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[23]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_awaddr[1]),
        .I3(s00_axi_awaddr[0]),
        .I4(s00_axi_wstrb[2]),
        .O(\slv_reg1[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[31]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_awaddr[1]),
        .I3(s00_axi_awaddr[0]),
        .I4(s00_axi_wstrb[3]),
        .O(\slv_reg1[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg1[7]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_awaddr[1]),
        .I3(s00_axi_awaddr[0]),
        .I4(s00_axi_wstrb[0]),
        .O(\slv_reg1[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(\slv_reg1_reg_n_0_[0] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(\slv_reg1_reg_n_0_[10] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(\slv_reg1_reg_n_0_[11] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(\slv_reg1_reg_n_0_[12] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(\slv_reg1_reg_n_0_[13] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(\slv_reg1_reg_n_0_[14] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(\slv_reg1_reg_n_0_[15] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[16]),
        .Q(raw_pat_len[0]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[17]),
        .Q(raw_pat_len[1]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[18]),
        .Q(raw_pat_len[2]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[19]),
        .Q(raw_pat_len[3]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(\slv_reg1_reg_n_0_[1] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[20]),
        .Q(raw_pat_len[4]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[21]),
        .Q(\slv_reg1_reg_n_0_[21] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[22]),
        .Q(\slv_reg1_reg_n_0_[22] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[23]_i_1_n_0 ),
        .D(s00_axi_wdata[23]),
        .Q(\slv_reg1_reg_n_0_[23] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[24]),
        .Q(\slv_reg1_reg_n_0_[24] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[25]),
        .Q(\slv_reg1_reg_n_0_[25] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[26]),
        .Q(\slv_reg1_reg_n_0_[26] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[27]),
        .Q(\slv_reg1_reg_n_0_[27] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[28]),
        .Q(\slv_reg1_reg_n_0_[28] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[29]),
        .Q(\slv_reg1_reg_n_0_[29] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(\slv_reg1_reg_n_0_[2] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[30]),
        .Q(\slv_reg1_reg_n_0_[30] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[31]_i_1_n_0 ),
        .D(s00_axi_wdata[31]),
        .Q(\slv_reg1_reg_n_0_[31] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(\slv_reg1_reg_n_0_[3] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(\slv_reg1_reg_n_0_[4] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(\slv_reg1_reg_n_0_[5] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(\slv_reg1_reg_n_0_[6] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(\slv_reg1_reg_n_0_[7] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(\slv_reg1_reg_n_0_[8] ),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg1_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg1[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(\slv_reg1_reg_n_0_[9] ),
        .R(u_seqdetect_core_n_0));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[15]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_awaddr[0]),
        .I3(s00_axi_wstrb[1]),
        .I4(s00_axi_awaddr[1]),
        .O(\slv_reg2[15]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[23]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_awaddr[0]),
        .I3(s00_axi_wstrb[2]),
        .I4(s00_axi_awaddr[1]),
        .O(\slv_reg2[23]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[31]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_awaddr[0]),
        .I3(s00_axi_wstrb[3]),
        .I4(s00_axi_awaddr[1]),
        .O(\slv_reg2[31]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h02000000)) 
    \slv_reg2[7]_i_1 
       (.I0(axi_bvalid),
        .I1(s00_axi_awaddr[2]),
        .I2(s00_axi_awaddr[0]),
        .I3(s00_axi_wstrb[0]),
        .I4(s00_axi_awaddr[1]),
        .O(\slv_reg2[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[0] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[0]),
        .Q(slv_reg2[0]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[10] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[10]),
        .Q(slv_reg2[10]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[11] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[11]),
        .Q(slv_reg2[11]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[12] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[12]),
        .Q(slv_reg2[12]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[13] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[13]),
        .Q(slv_reg2[13]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[14] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[14]),
        .Q(slv_reg2[14]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[15] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[15]),
        .Q(slv_reg2[15]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[16] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[16]),
        .Q(slv_reg2[16]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[17] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[17]),
        .Q(slv_reg2[17]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[18] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[18]),
        .Q(slv_reg2[18]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[19] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[19]),
        .Q(slv_reg2[19]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[1] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[1]),
        .Q(slv_reg2[1]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[20] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[20]),
        .Q(slv_reg2[20]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[21] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[21]),
        .Q(slv_reg2[21]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[22] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[22]),
        .Q(slv_reg2[22]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[23] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[23]_i_1_n_0 ),
        .D(s00_axi_wdata[23]),
        .Q(slv_reg2[23]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[24] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[24]),
        .Q(slv_reg2[24]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[25] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[25]),
        .Q(slv_reg2[25]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[26] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[26]),
        .Q(slv_reg2[26]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[27] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[27]),
        .Q(slv_reg2[27]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[28] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[28]),
        .Q(slv_reg2[28]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[29] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[29]),
        .Q(slv_reg2[29]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[2] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[2]),
        .Q(slv_reg2[2]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[30] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[30]),
        .Q(slv_reg2[30]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[31] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[31]_i_1_n_0 ),
        .D(s00_axi_wdata[31]),
        .Q(slv_reg2[31]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[3] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[3]),
        .Q(slv_reg2[3]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[4] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[4]),
        .Q(slv_reg2[4]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[5] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[5]),
        .Q(slv_reg2[5]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[6] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[6]),
        .Q(slv_reg2[6]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[7] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[7]_i_1_n_0 ),
        .D(s00_axi_wdata[7]),
        .Q(slv_reg2[7]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[8] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[8]),
        .Q(slv_reg2[8]),
        .R(u_seqdetect_core_n_0));
  FDRE #(
    .INIT(1'b0)) 
    \slv_reg2_reg[9] 
       (.C(s00_axi_aclk),
        .CE(\slv_reg2[15]_i_1_n_0 ),
        .D(s00_axi_wdata[9]),
        .Q(slv_reg2[9]),
        .R(u_seqdetect_core_n_0));
  design_de_70_seqdetect_ip_0_0_seqdetect_core u_seqdetect_core
       (.D(reg_data_out),
        .Q({slv_reg0[21:16],\slv_reg0_reg_n_0_[13] ,\slv_reg0_reg_n_0_[12] ,\slv_reg0_reg_n_0_[11] ,\slv_reg0_reg_n_0_[10] ,\slv_reg0_reg_n_0_[9] ,\slv_reg0_reg_n_0_[8] ,\slv_reg0_reg_n_0_[5] ,\slv_reg0_reg_n_0_[4] ,\slv_reg0_reg_n_0_[3] ,slv_reg0[2],\slv_reg0_reg_n_0_[1] ,\slv_reg0_reg_n_0_[0] }),
        .SR(u_seqdetect_core_n_0),
        .\axi_rdata_reg[13] (\axi_rdata[13]_i_2_n_0 ),
        .\axi_rdata_reg[14] (\axi_rdata[14]_i_2_n_0 ),
        .\axi_rdata_reg[15] (\axi_rdata[15]_i_2_n_0 ),
        .\axi_rdata_reg[1] (\axi_rdata[1]_i_3_n_0 ),
        .\axi_rdata_reg[21] ({\slv_reg1_reg_n_0_[21] ,raw_pat_len,\slv_reg1_reg_n_0_[15] ,\slv_reg1_reg_n_0_[14] ,\slv_reg1_reg_n_0_[13] ,\slv_reg1_reg_n_0_[12] ,\slv_reg1_reg_n_0_[11] ,\slv_reg1_reg_n_0_[10] ,\slv_reg1_reg_n_0_[9] ,\slv_reg1_reg_n_0_[8] ,\slv_reg1_reg_n_0_[7] ,\slv_reg1_reg_n_0_[6] ,\slv_reg1_reg_n_0_[5] ,\slv_reg1_reg_n_0_[4] ,\slv_reg1_reg_n_0_[3] ,\slv_reg1_reg_n_0_[2] ,\slv_reg1_reg_n_0_[1] ,\slv_reg1_reg_n_0_[0] }),
        .\axi_rdata_reg[22] (\axi_rdata[22]_i_2_n_0 ),
        .\axi_rdata_reg[23] (\axi_rdata[23]_i_2_n_0 ),
        .\axi_rdata_reg[24] (\axi_rdata[24]_i_2_n_0 ),
        .\axi_rdata_reg[25] (\axi_rdata[25]_i_2_n_0 ),
        .\axi_rdata_reg[26] (\axi_rdata[26]_i_2_n_0 ),
        .\axi_rdata_reg[27] (\axi_rdata[27]_i_2_n_0 ),
        .\axi_rdata_reg[28] (\axi_rdata[28]_i_2_n_0 ),
        .\axi_rdata_reg[29] (\axi_rdata[29]_i_2_n_0 ),
        .\axi_rdata_reg[30] (\axi_rdata[30]_i_2_n_0 ),
        .\axi_rdata_reg[31] (\axi_rdata[31]_i_2_n_0 ),
        .\axi_rdata_reg[5] (\axi_rdata[5]_i_2_n_0 ),
        .\axi_rdata_reg[6] (\axi_rdata[6]_i_2_n_0 ),
        .\axi_rdata_reg[7] (\axi_rdata[7]_i_2_n_0 ),
        .match_led(match_led),
        .s00_axi_aclk(s00_axi_aclk),
        .s00_axi_aresetn(s00_axi_aresetn),
        .sel0(sel0),
        .\stream_buf_reg[31]_0 (slv_reg2));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
