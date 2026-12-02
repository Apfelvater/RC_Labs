library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_template is

end tb_template;

architecture Behavioral of tb_template is
    
    constant CLK_PERIOD : time := 10 ns;
    signal clk          : std_logic;
    constant N          : natural := 7;
    signal x_test       : std_logic_vector (N-1 downto 0);
    signal y_test       : std_logic := '0';
    
    component design_1
        Port (
            SW : in std_logic_vector (N-1 downto 0);
            LED : out std_logic_vector (0 downto 0);
            CLK100MHZ : in std_logic
        );
    end component design_1;
    
begin

    dut : design_1
        port map(
            SW => x_test,
            CLK100MHZ => clk,
            LED(0) => y_test
        );

    proc_clk : process
    begin
        clk <= '0';
        wait for CLK_PERIOD/2;
        clk <= '1';
        wait for CLK_PERIOD/2;
    end process;
    
    
    proc_stimuli : process
    begin
        for i in (2**N)-1 downto 0 loop
            x_test <= std_logic_vector(to_unsigned(i, x_test'length));
            wait for CLK_PERIOD;
        end loop;
    end process;
    
end Behavioral;