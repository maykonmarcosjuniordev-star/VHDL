library IEEE;
use IEEE.Std_Logic_1164.all;

entity halffulladder is
port (SW: in std_logic_vector(3 downto 0);
      LEDR: out std_logic_vector(2 downto 0)
      );
end halffulladder;

architecture circuito_logico of halffulladder is
  signal W,X,Y,Z: std_logic;
begin 
  LEDR(0) <= W;
  W <= SW(2) xor SW(0);
  LEDR(1) <= X xor Y;
  X <= SW(3) xor SW(1);
  Y <= SW(2) and SW(0);
  LEDR(2) <= (X and Y) or Z;
  Z <= SW(3) and SW(1);
end circuito_logico;