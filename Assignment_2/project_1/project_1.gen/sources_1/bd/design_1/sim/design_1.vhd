--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2023 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2023.2 (lin64) Build 4029153 Fri Oct 13 20:13:54 MDT 2023
--Date        : Thu Nov 26 18:31:16 2026
--Host        : red-09 running 64-bit Ubuntu 22.04.5 LTS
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
    LED : out STD_LOGIC_VECTOR ( 0 to 0 );
    SW : in STD_LOGIC_VECTOR ( 6 downto 0 )
  );
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of design_1 : entity is "design_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=design_1,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=1,numReposBlks=1,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=1,numPkgbdBlks=0,bdsource=USER,synth_mode=None}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of design_1 : entity is "design_1.hwdef";
end design_1;

architecture STRUCTURE of design_1 is
  component design_1_f_nand_0_0 is
  port (
    x_in : in STD_LOGIC_VECTOR ( 6 downto 0 );
    clk : in STD_LOGIC;
    y_out : out STD_LOGIC
  );
  end component design_1_f_nand_0_0;
  signal CLK100MHZ_1 : STD_LOGIC;
  signal SW_1 : STD_LOGIC_VECTOR ( 6 downto 0 );
  signal f_nand_0_y_out : STD_LOGIC;
begin
  CLK100MHZ_1 <= CLK100MHZ;
  LED(0) <= f_nand_0_y_out;
  SW_1(6 downto 0) <= SW(6 downto 0);
f_nand_0: component design_1_f_nand_0_0
     port map (
      clk => CLK100MHZ_1,
      x_in(6 downto 0) => SW_1(6 downto 0),
      y_out => f_nand_0_y_out
    );
end STRUCTURE;
