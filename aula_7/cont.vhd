library ieee;
use ieee.std_logic_1164.all;
use IEEE.std_logic_arith.all; 
use IEEE.std_logic_unsigned.all;

entity cont is port ( 
  CLK: in std_logic;
  E: in std_logic;
  cl: in std_logic;
  max: out std_logic;
  S: out std_logic_vector(3 downto 0) );
end cont;

architecture behv of cont is
  signal m: std_logic;
  signal cnt: std_logic_vector(3 downto 0) := "0000";
begin
  
  process(CLK, e, cl)
  begin
    if cl = '1' then
      cnt <= "0000";
    elsif e = '0' and (CLK'event and CLK = '1') then	
      cnt <= cnt + "0001";
      if cnt = "1001" then
          m <= '1';
          cnt <= "0000";
      else
          m <= '0';
      end if;
    end if;
  end process;
  S <= cnt;
  max <= m;
end behv;