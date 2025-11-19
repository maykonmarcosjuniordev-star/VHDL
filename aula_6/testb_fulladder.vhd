library ieee;
use ieee.std_logic_1164.all;

entity testb_fulladder is
end testb_fulladder;

architecture tb of testb_fulladder is

    signal SA,SB,SCin,SS,SCout: std_logic;
    
    component fulladder is port (
      A,B,Cin: in std_logic;
      S,Cout: out std_logic
      );
    end component;

begin

    DUT: fulladder port map (A => SA, B => SB, Cin => SCin, S => SS, Cout => SCout);
    process
     constant timer: time := 10 ns;
     begin
         SA <= '0'; SB <= '0'; SCin <= '0';
         wait for timer;
         SA <= '0'; SB <= '0'; SCin <= '1';
         wait for timer;
         SA <= '0'; SB <= '1'; SCin <= '0';
         wait for timer;
         SA <= '0'; SB <= '1'; SCin <= '1';
         wait for timer;
         SA <= '1'; SB <= '0'; SCin <= '0';
         wait for timer;
         SA <= '1'; SB <= '0'; SCin <= '1';
         wait for timer;
         SA <= '1'; SB <= '1'; SCin <= '0';
         wait for timer;
         SA <= '1'; SB <= '1'; SCin <= '1';
         wait for timer;
         wait;
    end process;

end tb;