library IEEE;
use IEEE.Std_Logic_1164.all;

entity somador4_7seg is
port (SW: in std_logic_vector(7 downto 0);
      hex0: out std_logic_vector(6 downto 0);
      hex1: out std_logic_vector(6 downto 0)
      );
end somador4_7seg;

architecture circuito_logico of somador4_7seg is
  signal C0,C1,C2,S0,S1,S2,S3,S4: std_logic;
  signal toconvert: std_logic_vector(6 downto 0);

  component halfadder is
   port (A: in std_logic;
         B: in std_logic;
         S: out std_logic;
         Cout: out std_logic);
  end component;

  component fulladder is
   port (A: in std_logic;
         B: in std_logic;
         Cin: in std_logic;
         S: out std_logic;
         Cout: out std_logic);
  end component;
  
  component bin7seg99 is
    port (
        binaryin: in std_logic_vector (6 downto 0);
        hex1, hex0: out std_logic_vector (6 downto 0)
    );
  end component;

begin
  HA: halfadder port map (A => SW(0), B => SW(4), Cout => C0, S => S0);
  FA1: fulladder port map (A => SW(1), B => SW(5), Cin => C0, Cout => C1, S => S1);
  FA2: fulladder port map (A => SW(2), B => SW(6), Cin => C1, Cout => C2, S => S2);
  FA3: fulladder port map (A => SW(3), B => SW(7), Cin => C2, Cout => S4, S => S3);
  toconvert <= "00" & S4 & S3 & S2 & S1 & S0;
  bin7: bin7seg99 port map (binaryin => toconvert, hex0 => hex0, hex1 => hex1);
end circuito_logico;