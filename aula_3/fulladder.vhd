library IEEE;
use IEEE.Std_Logic_1164.all;

entity fulladder is
port (A: in std_logic;
      B: in std_logic;
      Cin: in std_logic;
      S: out std_logic;
      Cout: out std_logic
      );
end fulladder;

architecture circuito_logico of fulladder is
  signal X,Y,Z: std_logic;
begin 
  S <= X;
  X <= (A xor B) xor Cin;
  Cout <= Y or Z;
  Y <= Cin and (A xor B);
  Z <= A and B;
end circuito_logico;