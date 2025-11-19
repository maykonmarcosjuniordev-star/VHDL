library ieee;
use ieee.std_logic_1164.all;
entity FSM is port (
   clock: in std_logic;
   reset: in std_logic;
   x: out std_logic_vector(2 downto 0));
end FSM;
architecture fsm_1 of FSM is
   signal EAtual, PEstado: std_logic_vector(2 downto 0);
begin
	REG: process(clock,reset)
	begin
	    if (reset = '1') then
			EAtual <= "111";
        elsif (clock'event AND clock = '1') then 
         	EAtual <= PEstado;
	    end if;
	end process;
	PEstado <= "110" when EAtual = "111" else
    	       "100" when EAtual = "110" else
	           "000" when EAtual = "100" else
	           "111" when EAtual = "000";
	x <= EAtual;
end fsm_1;