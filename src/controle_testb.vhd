library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;

entity controle_testb is
end controle_testb;

architecture arc of controle_testb is

signal enter, reset, enter_left, enter_right, r1, e1: std_logic;
signal clk: std_logic := '0';
signal end_game, end_sequence, end_round, e2, e3, e4, e5, e6: std_logic;

component controle is port (
    CLK, enter, reset,  enter_left, enter_right: in std_logic;
    end_game, end_sequence, end_round: in std_logic;
    r1, e1, e2, e3, e4, e5, e6: out std_logic
    );
end component;
begin

tese: controle port map (clk => clk, enter => enter, reset => reset, enter_left => enter_left, enter_right => enter_right,
                         end_game => end_game, end_sequence => end_sequence, end_round => end_round, r1 => r1, e1 => e1,
                         e2 => e2, e3 => e3, e4 => e4, e5 => e5, e6 => e6);

clk <= not clk after 5 ns;
reset <= '0';
enter_left <= '0', '1' after 21 ns, '0' after 25 ns;
enter_right <= '0', '1' after 16 ns, '0' after 20 ns;
enter <= '0', '1' after 6 ns;
end_sequence <= '0', '1' after 11 ns;
end_round <= '0', '1' after 40 ns, '0' after 50 ns;
end_game <= '0', '1' after 80 ns, '0' after 90 ns;

end arc;