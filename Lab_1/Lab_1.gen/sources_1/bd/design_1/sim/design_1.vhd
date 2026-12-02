--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
--Date        : Thu Nov 19 17:12:51 2026
--Host        : red-01 running 64-bit Ubuntu 22.04.5 LTS
--Command     : generate_target design_1.bd
--Design      : design_1
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1 is
  port (
    CLK100MHZ : in STD_LOGIC;
    a_in : in STD_LOGIC;
    b_in : in STD_LOGIC;
    y_out : out STD_LOGIC
  );
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1 : entity is "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=1,numReposBlks=1,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,da_clkrst_cnt=1,synth_mode=None}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of design_1 : entity is "design_1.hwdef";
end design_1;

architecture STRUCTURE of design_1 is
  component design_1_no_reg_design_0_0 is
  port (
    clk : in STD_LOGIC;
    a_0 : in STD_LOGIC;
    b_0 : in STD_LOGIC;
    y_0 : out STD_LOGIC
  );
  end component design_1_no_reg_design_0_0;
  signal a_in_1 : STD_LOGIC;
  signal b_in_1 : STD_LOGIC;
  signal clk_1 : STD_LOGIC;
  signal no_reg_design_0_y_0 : STD_LOGIC;
begin
  a_in_1 <= a_in;
  b_in_1 <= b_in;
  clk_1 <= CLK100MHZ;
  y_out <= no_reg_design_0_y_0;
no_reg_design_0: component design_1_no_reg_design_0_0
     port map (
      a_0 => a_in_1,
      b_0 => b_in_1,
      clk => clk_1,
      y_0 => no_reg_design_0_y_0
    );
end STRUCTURE;
