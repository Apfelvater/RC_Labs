library IEEE;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_template is

end tb_template;

architecture Behavioral of tb_template is
    
    constant CLK_PERIOD : time := 10 ns;
    signal clk          : std_logic;
    signal test_a       : std_logic;
    signal test_b       : std_logic;
    signal test_y       : std_logic;
    
    component design_1
        Port (
            a_in : in std_logic;
            b_in : in std_logic;
            y_out : out std_logic;
            CLK100MHZ : in std_logic
        );
    end component design_1;
    
begin

    dut : design_1
        port map(
            a_in => test_a,
            b_in => test_b,
            y_out => test_y,
            CLK100MHZ => clk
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
        test_a <= '0';
        test_b <= '0';
        -- 00
        wait for CLK_PERIOD;
        -- 01
        test_a <= '0';
        test_b <= '1';
        wait for CLK_PERIOD;
        -- 11
        test_a <= '1';
        test_b <= '1';
        wait for CLK_PERIOD;
        -- 10
        test_a <= '1';
        test_b <= '0';
        wait for CLK_PERIOD;
        
    end process;
    
end Behavioral;