library IEEE;
use IEEE.Std_Logic_1164.all;
use ieee.std_logic_unsigned.all;

entity somador7seg is
port (AA,BB: in std_logic_vector(3 downto 0);
      A1,A0,B1,B0,S1,S0: out std_logic_vector(6 downto 0)
      );
end somador7seg;

architecture circuito_logico of somador7seg is

  component somador4 is
   port (A, B: in std_logic_vector;
         S: out std_logic_vector
         );
  end component;
  
  component bin7seg99 is
   port (
        binaryin: in std_logic_vector;
        hex1, hex0: out std_logic_vector
        );
  end component;

  signal concatA,concatB,concatS: std_logic_vector(6 downto 0);
  signal saidadosomador: std_logic_vector(4 downto 0);

  begin
  concatA <= "000" & AA;
  concatB <= "000" & BB;
  concatS <= "00" & saidadosomador;
  S4: somador4 port map (A => AA, B => BB, S => saidadosomador);
  bin7A: bin7seg99 port map (binaryin => concatA, hex1 => A1, hex0 => A0);
  bin7B: bin7seg99 port map (binaryin => concatB, hex1 => B1, hex0 => B0);
  bin7S: bin7seg99 port map (binaryin => concatS, hex1 => S1, hex0 => S0);
end circuito_logico;