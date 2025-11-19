library ieee;
use ieee.std_logic_1164.all;

entity regis_desl_comp is port (
	clock: in std_logic;	
	dd: in std_logic;
	R: in std_logic;
	E: in std_logic;
	Qq: out std_logic;
	P: out std_logic_vector(3 downto 0)
	);
end regis_desl_comp;

architecture behv of regis_desl_comp is
    signal q0,q1,q2,q3: std_logic;

    component D_FF is port (
	    CLK,EN,RST,D: in std_logic;
    	Q: out std_logic );
	end component;
begin
	ff1: D_FF port map (CLK => clock, en => e, rst => R, d => dd, q => q0);  
	ff2: D_FF port map (CLK => clock, en => e, rst => R, d => q0, q => q1);  
	ff3: D_FF port map (CLK => clock, en => e, rst => R, d => q1, q => q2);  
	ff4: D_FF port map (CLK => clock, en => e, rst => R, d => q2, q => q3);
	p(3) <= q0;
	p(2) <= q1;
	p(1) <= q2;
	p(0) <= q3;
	Qq <= q3;
end behv;