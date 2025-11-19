library IEEE;
use IEEE.Std_Logic_1164.all;

entity exercicio_1 is
port (a: in std_logic;
      b: in std_logic;
      c: in std_logic;
      d: in std_logic;
      w: out std_logic;
      x: out std_logic;
      y: out std_logic;
      z: out std_logic
      );
end exercicio_1;


architecture circuito_logico of exercicio_1 is
  signal n, o, p, q: std_logic;
begin 
  w <= n;
  n <= ((not a) and b) or (a and (not b) and (not c)) or (a and (not b) and (not d)) or (c and (not d)) or ((not a) and (not b) and c);
  x <= o;
  o <= ((not a) and (not b) and c) or ((not a) and (not b) and d) or ((not a) and (not c) and (b or d));
  y <= p;
  p <= (not d) and ((a and ((not b) or (not c))) or ((not a) and b and c));
  z <= q;
  q <= (not a) or ((not b) and (not c)) or ((not b) and (not d));
end circuito_logico;
