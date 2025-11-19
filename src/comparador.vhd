library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;

entity comparador is port(
    
    in0, in1: in  std_logic_vector(7 downto 0);
    S: out std_logic);
    
end comparador;

architecture arc of comparador is
begin
   process(in0, in1)
    begin
        if in0 = in1 then
            s <= '1';
        else
            s <= '0';
        end if;
    end process;
end arc;