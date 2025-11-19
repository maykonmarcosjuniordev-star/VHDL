library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_signed.all;
use IEEE.std_logic_arith.all;

entity cont_time_testb is
end cont_time_testb;

architecture behv of cont_time_testb is

component cont_time is port ( 
  CLK_1HZ, CLK, enable, r1: in std_logic;
  step: in std_logic_vector(7 downto 0);
  tc: out std_logic;
  S: out std_logic_vector(7 downto 0) );
end component;

  signal clk_1hz, clk: std_logic := '0';
  signal enable, r1, tc: std_logic;
  signal s, step: std_logic_vector(7 downto 0);

begin

testeb: cont_time port map (clk_1hz => clk_1hz, clk => clk, enable => enable, r1 => r1, step => step, tc => tc, s => s);
  clk <= not clk after 1 ns;
  clk_1hz <= not clk_1hz after 2 ns;
  r1 <= '0';
  enable <= '1';
  step <= "00000001";

end behv;