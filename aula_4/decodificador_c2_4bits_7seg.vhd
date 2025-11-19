library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.std_logic_arith.all; 
use IEEE.std_logic_unsigned.all;

entity decodificador_4bits_7seg is
port (c2:  in std_logic_vector(3 downto 0);
      s7seg:  out std_logic_vector(3 downto 0);
      Si: out std_logic);
end decodificador_4bits_7seg;

architecture circuito of decodificador_4bits_7seg is

  component complemento_de2 is
  port (X:  in std_logic_vector;
        Y:  out std_logic_vector
        );
    end component;
      
      component mux_2x1_4bits is
  port (A,B:  in std_logic_vector;
        E: in std_logic;
        S:  out std_logic_vector
       );
  end component;
  
  component decod_C2_4bits is
  port (C:  in std_logic_vector;
        F:  out std_logic_vector
        );
  end component;
      
  signal bit_sinal: std_logic;
  signal bits_magnitude,traducao: std_logic_vector(3 downto 0); 
  signal sinal,magnitude: std_logic_vector(3 downto 0);
  
  begin
  bits_magnitude <= c2;
  bit_sinal <= c2(3);
  Si <= bit_sinal;
  cd2: complemento_de2 port map (X => c2, Y => traducao);
  mux: mux_2x1_4bits port map (A => c2, B => traducao, E => bit_sinal, S => bits_magnitude);
  dc2: decod_C2_4bits port map (C => bits_magnitude, F => magnitude);
  
end circuito;