library IEEE;
use IEEE.Std_Logic_1164.all;

entity halfadder is
port (A: in std_logic;
      B: in std_logic;
      Cout: out std_logic;
      S: out std_logic
      );
end halfadder;

architecture circuito_logico of halfadder is
    signal X,Y: std_logic;
begin 
  S <= X;
  X <= A xor B;
  Cout <= Y;
  Y <= A and B;
end circuito_logico;