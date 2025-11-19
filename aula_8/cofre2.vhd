library ieee;
use ieee.std_logic_1164.all;

entity cofre2 is port (
   clock: in std_logic;
   reset,chave2,chave0,chave1: in std_logic;
   x: out std_logic);
end cofre2;

architecture lock of cofre2 is
   signal s: std_logic;
   signal cont: std_logic_vector(3 downto 0) := "0000";
begin
	process(clock,reset)
	begin
	    if (reset = '0') then
			s <= '0';
        elsif (clock'event AND clock = '1') then 
         	if cont = "0000" and chave2 = '0' and chave0 = '1' and chave1 = '1' then
         	    cont <= "0001";
         	elsif cont = "0001" and chave2 = '0' and chave0 = '1' and chave1 = '1' then
         	    cont <= "0011";
         	elsif cont = "0011" and chave2 = '1' and chave0 = '0' and chave1 = '1' then
         	    cont <= "0111";
         	elsif cont = "0111" and chave2 = '1' and chave0 = '1' and chave1 = '0' then
         	    cont <= "1111";
         	elsif cont = "1111" then
         	    s <= '1';
         	end if;
	    end if;
	end process;
	x <= s;
end lock;