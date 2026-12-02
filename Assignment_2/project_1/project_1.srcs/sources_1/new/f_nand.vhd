----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/19/2026 05:01:30 PM
-- Design Name: 
-- Module Name: f_nand - Behavioral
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

entity f_nand is
    generic ( N : natural range 2 to 16 := 7);
    Port ( x_in : in STD_LOGIC_VECTOR (N-1 downto 0);
           clk : in STD_LOGIC;
           y_out : out STD_LOGIC);
end f_nand;

architecture Behavioral of f_nand is

signal x_signal : std_logic_vector (N-1 downto 0);


begin

    process(clk)
        variable y_temp : std_logic;
        begin
        if rising_edge(clk) then
            y_temp := '1';
            x_signal <= x_in;
            for i in N-1 downto 0 loop
                y_temp := x_signal(i) and y_temp;
            end loop;
            y_out <= not y_temp;
        end if;
    end process;

end Behavioral;
