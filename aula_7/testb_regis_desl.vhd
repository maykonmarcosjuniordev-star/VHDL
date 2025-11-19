library ieee;
use ieee.std_logic_1164.all;

entity testb_regis_desl is
end testb_regis_desl;

architecture behv of testb_regis_desl is
    signal dd,rr,qq,q0,q1,q2,q3: std_logic;
    signal clock: std_logic := '0';
    
    component regis_desl is port (
	CLK: in std_logic;	
	D: in std_logic;
	R: in std_logic;
	Q: out std_logic;
	P: out std_logic_vector(3 downto 0)
    );
    end component;
begin
	rd: regis_desl port map (clk => clock, d => dd, r => rr, q => qq, p(0) => q3, p(1) => q2, p(2) => q1, p(3) => q0);
    clock <= not clock after 5 ns;
    process
    constant timer: time := 10 ns;
    begin
        dd <= '1';
        rr <= '1';
        wait for timer;
        rr <= '0';
        wait for timer;
        dd <= '0';
        wait for timer;
        dd <= '1';
        wait for timer;
        wait for timer;
        wait for timer;
        wait for timer;
    end process;
end behv;