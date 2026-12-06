// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (lin64) Build 5239630 Fri Nov 08 22:34:34 MST 2024
// Date        : Thu Nov 19 05:48:58 2026
// Host        : traxphil-VMware-Virtual-Platform running 64-bit Ubuntu 24.04.5 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/traxphil/Workspace/UCSD/embedded_personal/main_folder/project_files/project3/Q9/build/zu3/vivado/overlay.gen/sources_1/bd/design_1/ip/design_1_dft_0_0/design_1_dft_0_0_stub.v
// Design      : design_1_dft_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xczu3eg-sfvc784-2-e
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "design_1_dft_0_0,dft,{}" *) (* CORE_GENERATION_INFO = "design_1_dft_0_0,dft,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=hls,x_ipName=dft,x_ipVersion=1.0,x_ipCoreRevision=2114880226,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,C_S_AXI_CONTROL_ADDR_WIDTH=4,C_S_AXI_CONTROL_DATA_WIDTH=32}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* IP_DEFINITION_SOURCE = "HLS" *) (* X_CORE_INFO = "dft,Vivado 2024.2" *) (* hls_module = "yes" *) 
module design_1_dft_0_0(s_axi_control_ARADDR, 
  s_axi_control_ARREADY, s_axi_control_ARVALID, s_axi_control_AWADDR, 
  s_axi_control_AWREADY, s_axi_control_AWVALID, s_axi_control_BREADY, 
  s_axi_control_BRESP, s_axi_control_BVALID, s_axi_control_RDATA, s_axi_control_RREADY, 
  s_axi_control_RRESP, s_axi_control_RVALID, s_axi_control_WDATA, s_axi_control_WREADY, 
  s_axi_control_WSTRB, s_axi_control_WVALID, ap_clk, ap_rst_n, interrupt, real_in_TDATA, 
  real_in_TKEEP, real_in_TLAST, real_in_TREADY, real_in_TSTRB, real_in_TVALID, imag_in_TDATA, 
  imag_in_TKEEP, imag_in_TLAST, imag_in_TREADY, imag_in_TSTRB, imag_in_TVALID, 
  real_out_TDATA, real_out_TKEEP, real_out_TLAST, real_out_TREADY, real_out_TSTRB, 
  real_out_TVALID, imag_out_TDATA, imag_out_TKEEP, imag_out_TLAST, imag_out_TREADY, 
  imag_out_TSTRB, imag_out_TVALID)
/* synthesis syn_black_box black_box_pad_pin="s_axi_control_ARADDR[3:0],s_axi_control_ARREADY,s_axi_control_ARVALID,s_axi_control_AWADDR[3:0],s_axi_control_AWREADY,s_axi_control_AWVALID,s_axi_control_BREADY,s_axi_control_BRESP[1:0],s_axi_control_BVALID,s_axi_control_RDATA[31:0],s_axi_control_RREADY,s_axi_control_RRESP[1:0],s_axi_control_RVALID,s_axi_control_WDATA[31:0],s_axi_control_WREADY,s_axi_control_WSTRB[3:0],s_axi_control_WVALID,ap_rst_n,interrupt,real_in_TDATA[31:0],real_in_TKEEP[3:0],real_in_TLAST[0:0],real_in_TREADY,real_in_TSTRB[3:0],real_in_TVALID,imag_in_TDATA[31:0],imag_in_TKEEP[3:0],imag_in_TLAST[0:0],imag_in_TREADY,imag_in_TSTRB[3:0],imag_in_TVALID,real_out_TDATA[31:0],real_out_TKEEP[3:0],real_out_TLAST[0:0],real_out_TREADY,real_out_TSTRB[3:0],real_out_TVALID,imag_out_TDATA[31:0],imag_out_TKEEP[3:0],imag_out_TLAST[0:0],imag_out_TREADY,imag_out_TSTRB[3:0],imag_out_TVALID" */
/* synthesis syn_force_seq_prim="ap_clk" */;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control ARADDR" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME s_axi_control, ADDR_WIDTH 4, DATA_WIDTH 32, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, FREQ_HZ 99999985, ID_WIDTH 0, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0" *) input [3:0]s_axi_control_ARADDR;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control ARREADY" *) output s_axi_control_ARREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control ARVALID" *) input s_axi_control_ARVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control AWADDR" *) input [3:0]s_axi_control_AWADDR;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control AWREADY" *) output s_axi_control_AWREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control AWVALID" *) input s_axi_control_AWVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control BREADY" *) input s_axi_control_BREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control BRESP" *) output [1:0]s_axi_control_BRESP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control BVALID" *) output s_axi_control_BVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control RDATA" *) output [31:0]s_axi_control_RDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control RREADY" *) input s_axi_control_RREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control RRESP" *) output [1:0]s_axi_control_RRESP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control RVALID" *) output s_axi_control_RVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control WDATA" *) input [31:0]s_axi_control_WDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control WREADY" *) output s_axi_control_WREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control WSTRB" *) input [3:0]s_axi_control_WSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:aximm:1.0 s_axi_control WVALID" *) input s_axi_control_WVALID;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ap_clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_clk, ASSOCIATED_BUSIF s_axi_control:real_in:imag_in:real_out:imag_out, ASSOCIATED_RESET ap_rst_n, FREQ_HZ 99999985, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0" *) input ap_clk /* synthesis syn_isclock = 1 */;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 ap_rst_n RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input ap_rst_n;
  (* X_INTERFACE_INFO = "xilinx.com:signal:interrupt:1.0 interrupt INTERRUPT" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME interrupt, SENSITIVITY LEVEL_HIGH, PortWidth 1" *) output interrupt;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_in TDATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME real_in, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999985, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) input [31:0]real_in_TDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_in TKEEP" *) input [3:0]real_in_TKEEP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_in TLAST" *) input [0:0]real_in_TLAST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_in TREADY" *) output real_in_TREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_in TSTRB" *) input [3:0]real_in_TSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_in TVALID" *) input real_in_TVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_in TDATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME imag_in, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999985, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) input [31:0]imag_in_TDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_in TKEEP" *) input [3:0]imag_in_TKEEP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_in TLAST" *) input [0:0]imag_in_TLAST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_in TREADY" *) output imag_in_TREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_in TSTRB" *) input [3:0]imag_in_TSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_in TVALID" *) input imag_in_TVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_out TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME real_out, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999985, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [31:0]real_out_TDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_out TKEEP" *) output [3:0]real_out_TKEEP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_out TLAST" *) output [0:0]real_out_TLAST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_out TREADY" *) input real_out_TREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_out TSTRB" *) output [3:0]real_out_TSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 real_out TVALID" *) output real_out_TVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_out TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME imag_out, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999985, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [31:0]imag_out_TDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_out TKEEP" *) output [3:0]imag_out_TKEEP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_out TLAST" *) output [0:0]imag_out_TLAST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_out TREADY" *) input imag_out_TREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_out TSTRB" *) output [3:0]imag_out_TSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 imag_out TVALID" *) output imag_out_TVALID;
endmodule
