--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
--Date        : Thu Nov 19 17:04:54 2026
--Host        : red-01 running 64-bit Ubuntu 22.04.5 LTS
--Command     : generate_target design_2.bd
--Design      : design_2
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_2 is
  port (
    CLK100MHZ : in STD_LOGIC;
    a : in STD_LOGIC;
    b : in STD_LOGIC;
    y : out STD_LOGIC
  );
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_2 : entity is "design_2,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_2,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=1,numReposBlks=1,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,synth_mode=None}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of design_2 : entity is "design_2.hwdef";
end design_2;

architecture STRUCTURE of design_2 is
  component design_2_no_reg_design_0_0 is
  port (
    clk : in STD_LOGIC;
    a_0 : in STD_LOGIC;
    b_0 : in STD_LOGIC;
    y_0 : out STD_LOGIC
  );
  end component design_2_no_reg_design_0_0;
  signal CLK100MHZ_1 : STD_LOGIC;
  signal a_1 : STD_LOGIC;
  signal b_1 : STD_LOGIC;
  signal no_reg_design_0_y_0 : STD_LOGIC;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of CLK100MHZ : signal is "xilinx.com:signal:clock:1.0 CLK.CLK100MHZ CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of CLK100MHZ : signal is "XIL_INTERFACENAME CLK.CLK100MHZ, CLK_DOMAIN design_2_CLK100MHZ, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
begin
  CLK100MHZ_1 <= CLK100MHZ;
  a_1 <= a;
  b_1 <= b;
  y <= no_reg_design_0_y_0;
no_reg_design_0: component design_2_no_reg_design_0_0
     port map (
      a_0 => a_1,
      b_0 => b_1,
      clk => CLK100MHZ_1,
      y_0 => no_reg_design_0_y_0
    );
end STRUCTURE;
