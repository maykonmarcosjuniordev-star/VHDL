library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;

entity cont_round is port ( 
  CLK, r1, e4: in std_logic;
  tc: out std_logic;
  x: out std_logic_vector(3 downto 0) 
  );
end cont_round;

architecture behv of cont_round is
  signal t_c: std_logic := '0';
  signal cnt: std_logic_vector(3 downto 0) := "1111";
begin
  process(CLK, e4, r1)
  begin
    if r1 = '1' then
      cnt <= "1111";
      t_c <= '0';
    elsif e4 = '1' and CLK'event and CLK = '1' then	
      if cnt = "1110" then --"0000" then --
          t_c <= '1';
      else
          cnt <= cnt - "0001";
      end if;
    end if;
  end process;
  x <= cnt;
  tc <= t_c;
end behv;