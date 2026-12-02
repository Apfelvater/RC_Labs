----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/05/2026 04:43:53 PM
-- Design Name: 
-- Module Name: register_1 - Behavioral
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

entity register_1 is
    Port ( clk : in STD_LOGIC;
           d_in : in STD_LOGIC;
           q_out : out STD_LOGIC
           );
end register_1;

architecture Behavioral of register_1 is

begin
    
    process(clk)
    begin
        if rising_edge(clk) then
            q_out <= d_in;
        end if;
    
    end process;

end Behavioral;
