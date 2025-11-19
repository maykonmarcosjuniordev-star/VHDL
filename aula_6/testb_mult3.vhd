library ieee;
use ieee.std_logic_1164.all;

entity testb_mult3 is
end testb_mult3;

architecture tb of testb_mult3 is

    signal sx: std_logic_vector(3 downto 0);
    signal sy: std_logic_vector(5 downto 0);
    
    component mult3 is port (
      X: in std_logic_vector(3 downto 0);
      Y: out std_logic_vector(5 downto 0)
      );
    end component;

begin

    DUT: mult3 port map (X => sx, Y => sy);
    process
     constant timer: time := 10 ns;
     begin
         sx <= "0000";
         wait for timer;
         assert ((sy = "000000"))
         report "erro para 0." severity error;
         sx <= "0001";
         wait for timer;
         assert ((sy = "000011"))
         report "erro para 3." severity error;
         sx <= "0010";
         wait for timer;
         assert ((sy = "000110"))
         report "erro para 6." severity error;
         sx <= "0011";
         wait for timer;
         assert ((sy = "001001"))
         report "erro para 9." severity error;
         sx <= "0100";
         wait for timer;
         assert ((sy = "001100"))
         report "erro para 12." severity error;
         sx <= "0101";
         wait for timer;
         assert ((sy = "001111"))
         report "erro para 15." severity error;
         sx <= "0110";
         wait for timer;
         assert ((sy = "010010"))
         report "erro para 18." severity error;
         sx <= "0111";
         wait for timer;
         assert ((sy = "010101"))
         report "erro para 21." severity error;
         sx <= "1000";
         wait for timer;
         assert ((sy = "011000"))
         report "erro para 24." severity error;
         sx <= "1001";
         wait for timer;
         assert ((sy = "011011"))
         report "erro para 27." severity error;
         sx <= "1010";
         wait for timer;
         assert ((sy = "011110"))
         report "erro para 30." severity error;
         sx <= "1011";
         wait for timer;
         assert ((sy = "100001"))
         report "erro para 33." severity error;
         sx <= "1100";
         wait for timer;
         assert ((sy = "100100"))
         report "erro para 36." severity error;
         sx <= "1101";
         wait for timer;
         assert ((sy = "100111"))
         report "erro para 39." severity error;
         sx <= "1110";
         wait for timer;
         assert ((sy = "101010"))
         report "erro para 42." severity error;
         sx <= "1111";
         wait for timer;
         assert ((sy = "101101"))
         report "erro para 45." severity error;
         wait;
    end process;

end tb;