library ieee;
use ieee.std_logic_1164.all;
entity D_FF is port (
	CLK,EN,RST,D: in std_logic;
	Q: out std_logic );
end D_FF;
architecture behv of D_FF is
begin
	process(CLK,RST)
	begin
		if (RST = '0') then
			Q <= '0';
		elsif (CLK'event and CLK = '1') then
			if (EN = '1') then
				Q <= D;
			end if;
		end if;
	end process;
end behv;