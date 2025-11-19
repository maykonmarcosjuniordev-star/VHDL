library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;

entity registrador4 is port (
    S: in std_logic_vector(3 downto 0);
    r1, e1, clk: in std_logic;
    SEL: out std_logic_vector(3 downto 0));
end registrador4;

architecture arc of registrador4 is
begin
    process(r1, e1, clk)
    begin
    	if  r1 = '1' then
             SEL <= "0000";
    	elsif e1 = '1' and CLK'event and CLK = '1' then
             SEL <= S;
    	end if;
    end process;
end arc;