library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;

entity a_projeto_final is port (
    CLK, CLK_1Hz: in std_logic;
    SW: in std_logic_vector(17 downto 0);
    KEY0, key1, key2, key3: in std_logic;
    LEDR: out std_logic_vector(17 downto 0);
    HEX0,HEX1,HEX2,HEX3,HEX4,HEX5,HEX6,HEX7: out std_logic_vector(6 downto 0)
    );
end a_projeto_final;

architecture arc of a_projeto_final is
    signal r1, e1, e2, e3, e4, e5, e6, enter_left, enter_right: std_logic;
    signal end_game, end_sequence, end_round, enter, reset: std_logic;
    
    component ButtonPlay is port(

        KEY3, KEY2: in std_logic;
        Reset, clk: in std_Logic;
        BTN1, BTN0: out std_logic); 
    
    end component;
    
    component ButtonSync is port(

        KEY1, KEY0, CLK: in std_logic;
        BTN1, BTN0: out std_logic);

    end component;

    component datapath is port(

        SW: in std_logic_vector(17 downto 0);
        CLK, CLK_1Hz: in std_logic;
    	Enter_left, Enter_right: in std_logic;
        R1, E1, E2, E3, E4, E5, E6: in std_logic;
    	end_game, end_sequence, end_round: out std_logic;
        HEX7, HEX6, HEX5, HEX4, HEX3, HEX2, HEX1, HEX0: out std_logic_vector(6 downto 0);
        LEDR: out std_logic_vector(17 downto 0));
    
    end component;
        
    component controle is port (
        CLK, enter, reset, enter_left, enter_right: in std_logic;
        end_game, end_sequence, end_round: in std_logic;
        r1, e1, e2, e3, e4, e5, e6: out std_logic
        );
    end component;

  begin
    
    sync: Buttonsync port map(key1 => key1, key0 => key0, clk => clk, btn1 => enter, btn0 => reset);
    
    controla: controle port map (clk => clk, enter => enter, reset => reset, enter_left => enter_left,
    enter_right => enter_right, end_game => end_game, end_sequence => end_sequence, end_round => end_round,
    r1 => r1, e1 => e1, e2 => e2, e3 => e3, e4 => e4, e5 => e5, e6 => e6);
    
    play: Buttonplay port map (key3 => key3, key2 => key2, reset => e2, clk => clk,
                               btn1 => enter_left, btn0 => enter_right);
    
    data: datapath port map (SW => SW, clk => clk, clk_1hz => clk_1hz, enter_left => enter_left,
    enter_right => enter_right, r1 => r1, e1 => e1, e2 => e2, e3 => e3, e4 => e4, e5 => e5, e6 => e6, 
    end_game => end_game, end_sequence => end_sequence, end_round => end_round,  ledr => ledr, HEX7 => hex7, 
    HEX6 => hex6, HEX5 => hex5, HEX4 => hex4, HEX3 => hex3, HEX2 => hex2, HEX1 => hex1, HEX0 => hex0);

end arc;