library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;

entity cont_seq is port ( 
  CLK_1HZ, r1, e2, e5: in std_logic;
  tc: out std_logic;
  S: out std_logic_vector(1 downto 0) 
  );
end cont_seq;

architecture behv of cont_seq is
  signal cnt: std_logic_vector(1 downto 0) := "00";
begin
  process(CLK_1Hz, e2, e5, r1)
  begin
    if e5 = '1' or r1 = '1' then
      cnt <= "00";
      tc <= '0'; 
    elsif e2 = '1' and CLK_1Hz'event and CLK_1Hz = '1' then	
      if cnt = "11" then
          tc <= '1';
      else
          cnt <= cnt + "01";
          --tc <= '0';
      end if;
    end if;
  end process;
  S <= cnt;
end behv;