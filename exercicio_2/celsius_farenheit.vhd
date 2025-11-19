library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all; 
use IEEE.std_logic_unsigned.all;

entity celsius_farenheit is
port (celsius: in std_logic_vector(7 downto 0);
      chave: in std_logic; 
      faren0, faren1, faren2: out std_logic_vector(6 downto 0)
      );
end celsius_farenheit;

architecture circuito of celsius_farenheit is

  component soma8 is
  port (A, B: in std_logic_vector;
        S: out std_logic_vector
        );
    end component;
      
      component binbcd is
  port (bin_in: in std_logic_vector;
        bcd_out: out std_logic_vector
       );
  end component;
  
  component bcd7seg is
  port (bcd_in: in std_logic_vector;
        out_7seg: out std_logic_vector
       );
  end component;
      
  signal V: std_logic_vector(7 downto 0);
  signal x2: std_logic_vector(7 downto 0);
  signal soma32: std_logic_vector(7 downto 0);
  signal convert1: std_logic_vector(7 downto 0);
  signal convert2: std_logic_vector(11 downto 0);
  signal d0: std_logic_vector(3 downto 0);
  signal d1: std_logic_vector(3 downto 0);
  signal d2: std_logic_vector(3 downto 0);
  
  begin
  V <=  convert1 when chave = '0' else
        celsius;
  soma32 <= "00100000";
  d0 <= convert2(3 downto 0);
  d1 <= convert2(7 downto 4);
  d2 <= convert2(11 downto 8);
  s81: soma8 port map (A => celsius, B => celsius, S => x2);
  s82: soma8 port map (A => x2, B => soma32, S => convert1);
  bincd: binbcd port map (bin_in => V, bcd_out => convert2);
  bcd70: bcd7seg port map (bcd_in => d0, out_7seg => faren0);
  bcd71: bcd7seg port map (bcd_in => d1, out_7seg => faren1);
  bcd72: bcd7seg port map (bcd_in => d2, out_7seg => faren2);
  
end circuito;