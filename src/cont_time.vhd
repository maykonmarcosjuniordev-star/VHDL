library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_signed.all;
use IEEE.std_logic_arith.all;

entity cont_time is port ( 
  CLK_1HZ, CLK, enable, r1: in std_logic;
  step: in std_logic_vector(7 downto 0);
  tc: out std_logic;
  S: out std_logic_vector(7 downto 0) );
end cont_time;

architecture behv of cont_time is
  signal cnt: std_logic_vector(7 downto 0) := "01100011";
  signal t_c: std_logic := '0';
begin
  process(CLK_1hz, enable, r1)
  begin
    if r1 = '1' then
      cnt <= "01100011";
      t_c <= '0';
    
    elsif CLK_1hz'event and CLK_1hz = '1' and enable = '1' then
      if cnt < "00000001" then
          t_c <= '1';
      else
          cnt <= cnt - step;
      end if;
    end if;
  end process;
  S <= cnt;
  tc <= t_c;
end behv;