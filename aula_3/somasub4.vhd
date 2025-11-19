library IEEE;
use IEEE.Std_Logic_1164.all;

entity somasub4 is
port (AA: in std_logic_vector(3 downto 0);
      BB: in std_logic_vector(7 downto 4);
      C: in std_logic;
      SS: out std_logic_vector(4 downto 0));
end somasub4;

architecture circuito_logico of somasub4 is
  signal I: std_logic;
  signal C0,C1,C2,C3: std_logic_vector(3 downto 0);
  signal C4: std_logic_vector(4 downto 0);

  component somador4 is
   port (A: in std_logic_vector(3 downto 0);
      B: in std_logic_vector(3 downto 0);
      S: out std_logic_vector(4 downto 0)
      );
  end component;

begin
  C1 <= not BB(7 downto 4);
  C3 <= "0001";
  SOMA1: somador4 port map (A => C3, B => C1, S(3 downto 0) => C2, S(4) => I);
  C0 <= BB when C = '1' else
        C2;
  SOMA2: somador4 port map (A => AA, B => C0, S => C4);
  SS <= C4 when C = '1' else
        '1' &  not C4(3 downto 0);
end circuito_logico;