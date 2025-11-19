library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;

entity cont_seq_testb is
end cont_seq_testb;

architecture behv of cont_seq_testb is
component cont_seq is port ( 
  CLK_1HZ, r1, e2, e5: in std_logic;
  tc: out std_logic;
  S: out std_logic_vector(1 downto 0)
  );
end component;

signal r1, e2, e5, tc: std_logic;
signal clk: std_logic := '0';
signal S: std_logic_vector(1 downto 0);

begin
testeb: cont_seq port map (clk_1hz => clk, r1 => r1, e2 => e2, e5 => e5, tc => tc, s => s);
  clk <= not clk after 5 ns;
  r1 <= '1', '0' after 10 ns;
  e2 <= '0', '1' after 30 ns;
  e5 <= '1', '0' after 20 ns;
end behv;