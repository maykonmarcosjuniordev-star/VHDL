library ieee;
use ieee.std_logic_1164.all;

entity FSM_testb is
end FSM_testb;

architecture tb of FSM_testb is
   signal EA: std_logic_vector(2 downto 0) := "000";
   signal meu_clock, rst: std_logic := '0';
   component FSM is port (
       clock: in std_logic;
       reset: in std_logic;
       x: out std_logic_vector(2 downto 0));
    end component;
begin
	fsm_tb: FSM port map (clock => meu_clock, x => EA, reset => rst);
    meu_clock <= not meu_clock after 5 ns;
	process
	 constant timer: time := 10 ns;
	 begin
	    rst <= '1';
	    wait for timer;
	    rst <= '0';
	    wait for timer;
	    wait for timer;
	    wait for timer;
	    wait for timer;
	    wait for timer;
	    wait for timer;
	    rst <= '1';
	    wait for timer;
	    wait for timer;
	    wait for timer;
	    wait for timer;
	end process;
end tb;