library ieee;
use ieee.std_logic_1164.all;

entity regis_desl is port (
	CLK: in std_logic;	
	D: in std_logic;
	R: in std_logic;
	Q: out std_logic;
	P: out std_logic_vector(3 downto 0)
	);
end regis_desl;

architecture behv of regis_desl is
    signal q0,q1,q2,q3: std_logic;
begin
	process(CLK, R)
	begin
    	if  (R = '1') then
             q0 <= '0';
             q1 <= '0';
             q2 <= '0';
             q3 <= '0';
    	elsif (CLK'event and CLK = '1') then
             q0 <= D;
             q1 <= q0;
             q2 <= q1;
             q3 <= q2;
    	end if;
	end process;
	p(3) <= q0;
	p(2) <= q1;
	p(1) <= q2;
	p(0) <= q3;
	Q <= q3;
end behv;