library IEEE;
use IEEE.Std_Logic_1164.all;

entity mux_2x1_4bits is
port (A,B:  in std_logic_vector(3 downto 0);
      E: in std_logic;
      S:  out std_logic_vector(3 downto 0)
      );
end mux_2x1_4bits;

architecture decod of mux_2x1_4bits is
begin 
  S <= A when E = '0' else
       B;
end decod;