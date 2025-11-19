library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;

entity controle is port (
    CLK, enter, reset, enter_left, enter_right: in std_logic;
    end_game, end_sequence, end_round: in std_logic;
    r1, e1, e2, e3, e4, e5, e6: out std_logic
    );
end controle;

architecture arc of controle is
    type states is (init, setup, sequence, play, check, swait, result);
    signal ea: states := init;
    signal PEstado: states := setup;
    signal finish, enter_lr, int_left, int_right: std_logic;
  begin
  
  finish <= end_game or end_round;

  enter_lr <= (int_left and int_right) when (ea = play) else
              '0';
  
  process(enter_left, enter_right, ea)
   begin
    if enter_left = '1' then
      int_left <= '1';
    end if;
    if enter_right = '1' then
      int_right <= '1';
    end if;
    if ea = check then
      int_right <= '0';
      int_left <= '0';
    end if;
  end process;
  
  PEstado <= setup when (ea = init) else
             sequence when (ea = setup and enter = '1') else
             play when (ea = sequence and end_sequence = '1') else
             check when (ea = play and enter_lr = '1') else
             swait when (ea = check) else
             result when (ea = swait and finish = '1') else
             sequence when (ea = swait and enter = '1') else
             init when (ea = result and enter = '1') else
             ea;
  
  process(reset, CLK)
    begin
        if reset = '1' then
            ea <= init;
        elsif rising_edge(clk) then
            ea <= PEstado;
        end if;
  end process;
 

    r1 <= '1' when (ea = init) else 
          '0';
    e1 <= '1' when (ea = setup) else 
          '0';
    e2 <= '1' when (ea = sequence) else 
          '0';
    e3 <= '1' when (ea = play) else 
          '0';
    e4 <= '1' when (ea = check) else 
          '0';
    e5 <= '1' when (ea = swait) else 
          '0';
    e6 <= '1' when (ea = result) else 
          '0';

end arc;