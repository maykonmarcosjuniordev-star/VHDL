library IEEE;
use IEEE.Std_Logic_1164.all;

entity somasub8 is
port (AA: in std_logic_vector(7 downto 0);
      BB: in std_logic_vector(15 downto 8);
      C: in std_logic;
      SS: out std_logic_vector(7 downto 0));
end somasub8;

architecture circuito_logico of somasub8 is
  signal I: std_logic;
  signal C0,C1,C2,C3,C4,C5,C6: std_logic_vector(7 downto 0);

  component somador8 is
   port (A: in std_logic_vector(7 downto 0);
      B: in std_logic_vector(7 downto 0);
      S: out std_logic_vector(7 downto 0)
      );
  end component;

begin
  C1 <=  not BB(15 downto 8);
  C3 <= "00000001";
  SOMA1: somador8 port map (A => C3, B => C1, S => C2);
  C0 <= BB when C = '1' else
        C2;
  C5 <= (not C4(7 downto 0));
  SOMA2: somador8 port map (A => AA, B => C0, S => C4);
  SOMA3: somador8 port map (A => C3, B => C5, S => C6);
  SS <= C4 when C = '1' else
        C6;
end circuito_logico;