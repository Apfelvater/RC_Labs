----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/12/2026 04:21:49 PM
-- Design Name: 
-- Module Name: no_reg_design - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity no_reg_design is
    Port ( clk : in STD_LOGIC;
           a_0 : in STD_LOGIC;
           b_0 : in STD_LOGIC;
           y_0 : out STD_LOGIC);
end no_reg_design;

architecture Behavioral of no_reg_design is

signal a_signal, b_signal :  std_logic;

begin
    
    process(clk)
    begin
        if rising_edge(clk) then
            a_signal <= a_0;
            b_signal <= b_0;
            y_0 <= a_signal and b_signal;
        end if;
    end process;

end Behavioral;
