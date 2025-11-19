library IEEE;
use IEEE.Std_Logic_1164.all;

entity mult3 is
port (A: in std_logic_vector(3 downto 0);
      S: out std_logic_vector(5 downto 0)
      );
end mult3;

architecture circuito_logico of mult3 is
  signal C0: std_logic_vector(3 downto 0);

  component somador4 is
   port (A: in std_logic_vector(3 downto 0);
      B: in std_logic_vector(3 downto 0);
      S: out std_logic_vector(4 downto 0)
      );
  end component;
  
begin
  SOMA1: somador4 port map (A => A, B => A, S(3 downto 0) => C0, S(4) => S(5));
  SOMA2: somador4 port map (A => A, B => C0, S => S(4 downto 0));
end circuito_logico;