library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;

entity registrador16 is port (
    S: in std_logic_vector(15 downto 0);
    r1, enter, clk: in std_logic;
    play: out std_logic_vector(15 downto 0));
end registrador16;

architecture arc of registrador16 is
begin
    process(r1, enter, clk)
    begin
    	if  r1 = '1' then
             play <= "0000000000000000";
    	elsif enter = '1' then -- and CLK'event and CLK = '1' then
             play <= S;
    	end if;
    end process;
end arc;