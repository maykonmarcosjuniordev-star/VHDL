library ieee;
use ieee.std_logic_1164.all;

entity cofre is port (
   clock: in std_logic;
   reset,chave2,chave0,chave1: in std_logic;
   x: out std_logic);
end cofre;

architecture lock of cofre is
   signal s: std_logic;
   signal cont: std_logic_vector(2 downto 0) := "000";
begin
	process(clock,reset)
	begin
	    if (reset = '0') then
			s <= '0';
        elsif (clock'event AND clock = '1') then 
         	if cont = "000" and chave2 = '0' and chave0 = '1' and chave1 = '1' then
         	    cont <= "001";
         	elsif cont = "001" and chave2 = '1' and chave0 = '0' and chave1 = '1' then
         	    cont <= "011";
         	elsif cont = "011" and chave2 = '1' and chave0 = '1' and chave1 = '0' then
         	    cont <= "111";
         	elsif cont = "111" then
         	    s <= '1';
         	end if;
	    end if;
	end process;
	x <= s;
end lock;