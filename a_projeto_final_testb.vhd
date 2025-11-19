library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;

entity a_projeto_final_testb is
end a_projeto_final_testb;

architecture arc of a_projeto_final_testb is
    signal CLK, CLK_1Hz: std_logic := '0';
    signal SW: std_logic_vector(17 downto 0);
    signal KEY0, KEY1, KEY2, KEY3: std_logic;
    signal LEDR: std_logic_vector(17 downto 0);
    signal HEX0,HEX1,HEX2,HEX3,HEX4,HEX5,HEX6,HEX7: std_logic_vector(6 downto 0);
    
    component a_projeto_final is port (
    CLK, CLK_1Hz: in std_logic;
    SW: in std_logic_vector(17 downto 0);
    KEY0, KEY1, KEY2, KEY3: in std_logic;
    LEDR: out std_logic_vector(17 downto 0);
    HEX0,HEX1,HEX2,HEX3,HEX4,HEX5,HEX6,HEX7: out std_logic_vector(6 downto 0)
    );
    end component;
    

begin
    
teste: a_projeto_final port map (clk => clk, clk_1hz => clk_1hz, sw => sw, key0 => key0, key1 => key1, key2 => key2,
                                 key3 => key3, ledr => ledr, hex0 => hex0, hex1 => hex1, hex2 => hex2, hex3 => hex3,
                                 hex4 => hex4, hex5 => hex5, hex6 => hex6, hex7 => hex7);

clk <= not clk after 1 ns;
clk_1hz <= not clk_1hz after 1 ns;
sw <= "000000000000000000", "100000000000000001" after 15 ns;
key0 <= '1';
key1 <= '1', '0' after 10 ns, '1' after 25 ns, '0' after 75 ns, '1' after 80 ns, '1' after 120 ns, '1' after 130 ns,
'0' after 140 ns, '1' after 160 ns, '0' after 170 ns;
key2 <= '1';
key3 <= '1', '0' after 25 ns, '1' after 75 ns, '0' after 80 ns, '1' after 120 ns, '0' after 130 ns, '1' after 140 ns,
'0' after 160 ns;

end arc;