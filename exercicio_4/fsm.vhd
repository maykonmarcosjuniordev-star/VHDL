library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;
entity FSM is port (
   clock: in std_logic;
   reset: in std_logic;
   b: in std_logic;
   s: out std_logic_vector(1 downto 0));
end FSM;
architecture fsm_1 of FSM is
   --signal bb: std_logic;
   signal saida: std_logic_vector(1 downto 0);
   signal EA: std_logic_vector(2 downto 0);
begin
	
	process(clock,reset, b)
	begin
	    if (reset = '1') then
			saida <= "11";
			EA <= "000";
        elsif (clock'event AND clock = '1') then
            if EA = "000" and b = '1' then
                saida <= "01";
                EA <= "001";
                
            elsif EA = "001" then
                saida <= "00";
                EA <= "010";
            
            elsif EA = "010" and b = '0' then
                saida <= "10";
                EA <= "011";
            
            elsif EA = "011" then
                saida <= "00";
                EA <= "100";
            
            elsif EA = "100" then
                saida <= "11";
                EA <= "000";
                
            end if;
	    end if;
	end process;
	s <= saida;
end fsm_1;