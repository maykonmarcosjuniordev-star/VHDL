library ieee;
use ieee.std_logic_1164.all;
use IEEE.std_logic_arith.all; 
use IEEE.std_logic_unsigned.all;

entity regis_multi is port (
	CLK: in std_logic;	
	E: in std_logic;
	D: in std_logic_vector(7 downto 0);
	s: in std_logic_vector(9 downto 8);
	P: out std_logic_vector(7 downto 0)
	);
end regis_multi;

architecture behv of regis_multi is
    signal dd: std_logic_vector(7 downto 0) := "00000000";
    signal sel: std_logic_vector(1 downto 0);
begin
    sel <= s;
    	process(CLK, s)
    	begin
            if (CLK'event and CLK = '1') then
                if sel = "00" then
                    dd <= dd + d;
                elsif sel = "01" then
                    dd <= d;
                elsif sel = "10" then
                    dd <= '0' & dd(7 downto 1);
                elsif sel = "11" then
                    dd <= dd(6 downto 0) & '0';
                end if;
        	end if;
    	end process;
	p <= dd;
end behv;