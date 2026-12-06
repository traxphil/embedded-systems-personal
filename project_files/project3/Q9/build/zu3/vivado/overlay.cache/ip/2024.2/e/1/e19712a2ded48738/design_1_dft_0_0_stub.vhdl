-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (lin64) Build 5239630 Fri Nov 08 22:34:34 MST 2024
-- Date        : Thu Nov 19 05:48:57 2026
-- Host        : traxphil-VMware-Virtual-Platform running 64-bit Ubuntu 24.04.5 LTS
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ design_1_dft_0_0_stub.vhdl
-- Design      : design_1_dft_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xczu3eg-sfvc784-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    s_axi_control_ARADDR : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_control_ARREADY : out STD_LOGIC;
    s_axi_control_ARVALID : in STD_LOGIC;
    s_axi_control_AWADDR : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_control_AWREADY : out STD_LOGIC;
    s_axi_control_AWVALID : in STD_LOGIC;
    s_axi_control_BREADY : in STD_LOGIC;
    s_axi_control_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_BVALID : out STD_LOGIC;
    s_axi_control_RDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_RREADY : in STD_LOGIC;
    s_axi_control_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    s_axi_control_RVALID : out STD_LOGIC;
    s_axi_control_WDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    s_axi_control_WREADY : out STD_LOGIC;
    s_axi_control_WSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    s_axi_control_WVALID : in STD_LOGIC;
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    interrupt : out STD_LOGIC;
    real_in_TDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    real_in_TKEEP : in STD_LOGIC_VECTOR ( 3 downto 0 );
    real_in_TLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    real_in_TREADY : out STD_LOGIC;
    real_in_TSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    real_in_TVALID : in STD_LOGIC;
    imag_in_TDATA : in STD_LOGIC_VECTOR ( 31 downto 0 );
    imag_in_TKEEP : in STD_LOGIC_VECTOR ( 3 downto 0 );
    imag_in_TLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    imag_in_TREADY : out STD_LOGIC;
    imag_in_TSTRB : in STD_LOGIC_VECTOR ( 3 downto 0 );
    imag_in_TVALID : in STD_LOGIC;
    real_out_TDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    real_out_TKEEP : out STD_LOGIC_VECTOR ( 3 downto 0 );
    real_out_TLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    real_out_TREADY : in STD_LOGIC;
    real_out_TSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    real_out_TVALID : out STD_LOGIC;
    imag_out_TDATA : out STD_LOGIC_VECTOR ( 31 downto 0 );
    imag_out_TKEEP : out STD_LOGIC_VECTOR ( 3 downto 0 );
    imag_out_TLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    imag_out_TREADY : in STD_LOGIC;
    imag_out_TSTRB : out STD_LOGIC_VECTOR ( 3 downto 0 );
    imag_out_TVALID : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_dft_0_0,dft,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "design_1_dft_0_0,dft,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=hls,x_ipName=dft,x_ipVersion=1.0,x_ipCoreRevision=2114880226,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,C_S_AXI_CONTROL_ADDR_WIDTH=4,C_S_AXI_CONTROL_DATA_WIDTH=32}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "HLS";
  attribute hls_module : string;
  attribute hls_module of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "s_axi_control_ARADDR[3:0],s_axi_control_ARREADY,s_axi_control_ARVALID,s_axi_control_AWADDR[3:0],s_axi_control_AWREADY,s_axi_control_AWVALID,s_axi_control_BREADY,s_axi_control_BRESP[1:0],s_axi_control_BVALID,s_axi_control_RDATA[31:0],s_axi_control_RREADY,s_axi_control_RRESP[1:0],s_axi_control_RVALID,s_axi_control_WDATA[31:0],s_axi_control_WREADY,s_axi_control_WSTRB[3:0],s_axi_control_WVALID,ap_clk,ap_rst_n,interrupt,real_in_TDATA[31:0],real_in_TKEEP[3:0],real_in_TLAST[0:0],real_in_TREADY,real_in_TSTRB[3:0],real_in_TVALID,imag_in_TDATA[31:0],imag_in_TKEEP[3:0],imag_in_TLAST[0:0],imag_in_TREADY,imag_in_TSTRB[3:0],imag_in_TVALID,real_out_TDATA[31:0],real_out_TKEEP[3:0],real_out_TLAST[0:0],real_out_TREADY,real_out_TSTRB[3:0],real_out_TVALID,imag_out_TDATA[31:0],imag_out_TKEEP[3:0],imag_out_TLAST[0:0],imag_out_TREADY,imag_out_TSTRB[3:0],imag_out_TVALID";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of s_axi_control_ARADDR : signal is "xilinx.com:interface:aximm:1.0 s_axi_control ARADDR";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of s_axi_control_ARADDR : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of s_axi_control_ARADDR : signal is "XIL_INTERFACENAME s_axi_control, ADDR_WIDTH 4, DATA_WIDTH 32, PROTOCOL AXI4LITE, READ_WRITE_MODE READ_WRITE, FREQ_HZ 99999985, ID_WIDTH 0, AWUSER_WIDTH 0, ARUSER_WIDTH 0, WUSER_WIDTH 0, RUSER_WIDTH 0, BUSER_WIDTH 0, HAS_BURST 0, HAS_LOCK 0, HAS_PROT 0, HAS_CACHE 0, HAS_QOS 0, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 0, NUM_READ_OUTSTANDING 1, NUM_WRITE_OUTSTANDING 1, MAX_BURST_LENGTH 1, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of s_axi_control_ARREADY : signal is "xilinx.com:interface:aximm:1.0 s_axi_control ARREADY";
  attribute X_INTERFACE_INFO of s_axi_control_ARVALID : signal is "xilinx.com:interface:aximm:1.0 s_axi_control ARVALID";
  attribute X_INTERFACE_INFO of s_axi_control_AWADDR : signal is "xilinx.com:interface:aximm:1.0 s_axi_control AWADDR";
  attribute X_INTERFACE_INFO of s_axi_control_AWREADY : signal is "xilinx.com:interface:aximm:1.0 s_axi_control AWREADY";
  attribute X_INTERFACE_INFO of s_axi_control_AWVALID : signal is "xilinx.com:interface:aximm:1.0 s_axi_control AWVALID";
  attribute X_INTERFACE_INFO of s_axi_control_BREADY : signal is "xilinx.com:interface:aximm:1.0 s_axi_control BREADY";
  attribute X_INTERFACE_INFO of s_axi_control_BRESP : signal is "xilinx.com:interface:aximm:1.0 s_axi_control BRESP";
  attribute X_INTERFACE_INFO of s_axi_control_BVALID : signal is "xilinx.com:interface:aximm:1.0 s_axi_control BVALID";
  attribute X_INTERFACE_INFO of s_axi_control_RDATA : signal is "xilinx.com:interface:aximm:1.0 s_axi_control RDATA";
  attribute X_INTERFACE_INFO of s_axi_control_RREADY : signal is "xilinx.com:interface:aximm:1.0 s_axi_control RREADY";
  attribute X_INTERFACE_INFO of s_axi_control_RRESP : signal is "xilinx.com:interface:aximm:1.0 s_axi_control RRESP";
  attribute X_INTERFACE_INFO of s_axi_control_RVALID : signal is "xilinx.com:interface:aximm:1.0 s_axi_control RVALID";
  attribute X_INTERFACE_INFO of s_axi_control_WDATA : signal is "xilinx.com:interface:aximm:1.0 s_axi_control WDATA";
  attribute X_INTERFACE_INFO of s_axi_control_WREADY : signal is "xilinx.com:interface:aximm:1.0 s_axi_control WREADY";
  attribute X_INTERFACE_INFO of s_axi_control_WSTRB : signal is "xilinx.com:interface:aximm:1.0 s_axi_control WSTRB";
  attribute X_INTERFACE_INFO of s_axi_control_WVALID : signal is "xilinx.com:interface:aximm:1.0 s_axi_control WVALID";
  attribute X_INTERFACE_INFO of ap_clk : signal is "xilinx.com:signal:clock:1.0 ap_clk CLK";
  attribute X_INTERFACE_MODE of ap_clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER of ap_clk : signal is "XIL_INTERFACENAME ap_clk, ASSOCIATED_BUSIF s_axi_control:real_in:imag_in:real_out:imag_out, ASSOCIATED_RESET ap_rst_n, FREQ_HZ 99999985, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of ap_rst_n : signal is "xilinx.com:signal:reset:1.0 ap_rst_n RST";
  attribute X_INTERFACE_MODE of ap_rst_n : signal is "slave";
  attribute X_INTERFACE_PARAMETER of ap_rst_n : signal is "XIL_INTERFACENAME ap_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of interrupt : signal is "xilinx.com:signal:interrupt:1.0 interrupt INTERRUPT";
  attribute X_INTERFACE_MODE of interrupt : signal is "master";
  attribute X_INTERFACE_PARAMETER of interrupt : signal is "XIL_INTERFACENAME interrupt, SENSITIVITY LEVEL_HIGH, PortWidth 1";
  attribute X_INTERFACE_INFO of real_in_TDATA : signal is "xilinx.com:interface:axis:1.0 real_in TDATA";
  attribute X_INTERFACE_MODE of real_in_TDATA : signal is "slave";
  attribute X_INTERFACE_PARAMETER of real_in_TDATA : signal is "XIL_INTERFACENAME real_in, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999985, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of real_in_TKEEP : signal is "xilinx.com:interface:axis:1.0 real_in TKEEP";
  attribute X_INTERFACE_INFO of real_in_TLAST : signal is "xilinx.com:interface:axis:1.0 real_in TLAST";
  attribute X_INTERFACE_INFO of real_in_TREADY : signal is "xilinx.com:interface:axis:1.0 real_in TREADY";
  attribute X_INTERFACE_INFO of real_in_TSTRB : signal is "xilinx.com:interface:axis:1.0 real_in TSTRB";
  attribute X_INTERFACE_INFO of real_in_TVALID : signal is "xilinx.com:interface:axis:1.0 real_in TVALID";
  attribute X_INTERFACE_INFO of imag_in_TDATA : signal is "xilinx.com:interface:axis:1.0 imag_in TDATA";
  attribute X_INTERFACE_MODE of imag_in_TDATA : signal is "slave";
  attribute X_INTERFACE_PARAMETER of imag_in_TDATA : signal is "XIL_INTERFACENAME imag_in, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999985, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of imag_in_TKEEP : signal is "xilinx.com:interface:axis:1.0 imag_in TKEEP";
  attribute X_INTERFACE_INFO of imag_in_TLAST : signal is "xilinx.com:interface:axis:1.0 imag_in TLAST";
  attribute X_INTERFACE_INFO of imag_in_TREADY : signal is "xilinx.com:interface:axis:1.0 imag_in TREADY";
  attribute X_INTERFACE_INFO of imag_in_TSTRB : signal is "xilinx.com:interface:axis:1.0 imag_in TSTRB";
  attribute X_INTERFACE_INFO of imag_in_TVALID : signal is "xilinx.com:interface:axis:1.0 imag_in TVALID";
  attribute X_INTERFACE_INFO of real_out_TDATA : signal is "xilinx.com:interface:axis:1.0 real_out TDATA";
  attribute X_INTERFACE_MODE of real_out_TDATA : signal is "master";
  attribute X_INTERFACE_PARAMETER of real_out_TDATA : signal is "XIL_INTERFACENAME real_out, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999985, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of real_out_TKEEP : signal is "xilinx.com:interface:axis:1.0 real_out TKEEP";
  attribute X_INTERFACE_INFO of real_out_TLAST : signal is "xilinx.com:interface:axis:1.0 real_out TLAST";
  attribute X_INTERFACE_INFO of real_out_TREADY : signal is "xilinx.com:interface:axis:1.0 real_out TREADY";
  attribute X_INTERFACE_INFO of real_out_TSTRB : signal is "xilinx.com:interface:axis:1.0 real_out TSTRB";
  attribute X_INTERFACE_INFO of real_out_TVALID : signal is "xilinx.com:interface:axis:1.0 real_out TVALID";
  attribute X_INTERFACE_INFO of imag_out_TDATA : signal is "xilinx.com:interface:axis:1.0 imag_out TDATA";
  attribute X_INTERFACE_MODE of imag_out_TDATA : signal is "master";
  attribute X_INTERFACE_PARAMETER of imag_out_TDATA : signal is "XIL_INTERFACENAME imag_out, TUSER_WIDTH 0, TDATA_NUM_BYTES 4, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 99999985, PHASE 0.0, CLK_DOMAIN design_1_zynq_ultra_ps_e_0_0_pl_clk0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of imag_out_TKEEP : signal is "xilinx.com:interface:axis:1.0 imag_out TKEEP";
  attribute X_INTERFACE_INFO of imag_out_TLAST : signal is "xilinx.com:interface:axis:1.0 imag_out TLAST";
  attribute X_INTERFACE_INFO of imag_out_TREADY : signal is "xilinx.com:interface:axis:1.0 imag_out TREADY";
  attribute X_INTERFACE_INFO of imag_out_TSTRB : signal is "xilinx.com:interface:axis:1.0 imag_out TSTRB";
  attribute X_INTERFACE_INFO of imag_out_TVALID : signal is "xilinx.com:interface:axis:1.0 imag_out TVALID";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "dft,Vivado 2024.2";
begin
end;
