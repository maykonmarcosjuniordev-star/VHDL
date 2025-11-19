library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use IEEE.std_logic_arith.all;

entity datapath is port(

    SW: in std_logic_vector(17 downto 0);
    CLK, CLK_1Hz: in std_logic;
	Enter_left, Enter_right: in std_logic;
    R1, E1, E2, E3, E4, E5, E6: in std_logic;
	end_game, end_sequence, end_round: out std_logic;
    HEX7, HEX6, HEX5, HEX4, HEX3, HEX2, HEX1, HEX0: out std_logic_vector(6 downto 0);
    LEDR: out std_logic_vector(17 downto 0));

end datapath;

architecture arc_data of datapath is

----- components

component decoder_termometrico is port(
    
    X: in  std_logic_vector(3 downto 0);
    S: out std_Logic_vector(15 downto 0));
    
end component;

component DecBCD is port (

	input: in  std_logic_vector(7 downto 0);
	output: out std_logic_vector(7 downto 0));

end component;

component ROM0 is port (

    address : in  std_logic_vector(3 downto 0);
    data    : out std_logic_vector(79 downto 0));
    
end component;

component ROM1 is port (

    address : in  std_logic_vector(3 downto 0);
    data    : out std_logic_vector(79 downto 0));
    
end component;

component ROM2 is port (

    address : in  std_logic_vector(3 downto 0);
    data    : out std_logic_vector(79 downto 0));
    
end component;

component ROM3 is port (

    address : in  std_logic_vector(3 downto 0);
    data    : out std_logic_vector(79 downto 0));
    
end component;

component Comparador is port(
    
    in0, in1: in std_logic_vector(7 downto 0);
    S: out std_logic);
    
end component;

component Mux2_1x4 is port(

    S     : in  std_logic;
    L0, L1: in  std_logic_vector(3 downto 0);
    D     : out std_logic_vector(3 downto 0));
    
end component;

component Mux2_1x8 is port(

    S     : in  std_logic;
    L0, L1: in  std_logic_vector(7 downto 0);
    D     : out std_logic_vector(7 downto 0));
    
end component;

component Mux4_1x8 is port(

    S             : in  std_logic_vector(1 downto 0);
    L0, L1, L2, L3: in  std_logic_vector(7 downto 0);
    D             : out std_logic_vector(7 downto 0));
    
end component;

component Mux4_1x9 is port(

    S: in std_logic_vector(1 downto 0);
    L0, L1, L2, L3: in std_logic_vector(8 downto 0);
    D: out std_logic_vector(8 downto 0));
    
end component;

component Mux4_1x80 is port(

    S: in std_logic_vector(1 downto 0);
    L0, L1, L2, L3: in std_logic_vector(79 downto 0);
    D: out std_logic_vector(79 downto 0));
    
end component Mux4_1x80;

component decod7seg is port (

	input  : in  std_logic_vector(3 downto 0);
	output : out std_logic_vector(6 downto 0));

end component;

------------------------completar os components que faltam------------------------------

component cont_seq is port(

  CLK_1HZ, r1, e2, e5: in std_logic;
  tc: out std_logic;
  S: out std_logic_vector(1 downto 0) 
  );
    
end component;

component cont_round is port(
    
    CLK, r1, e4: in std_logic;
    tc: out std_logic;
    x: out std_logic_vector(3 downto 0) 
    );
    
end component;

component cont_time is port(
    
  CLK_1HZ, CLK, enable, r1: in std_logic;
  step: in std_logic_vector(7 downto 0);
  tc: out std_logic;
  S: out std_logic_vector(7 downto 0) );
    
end component;

component registrador4 is port(
    
    S: in std_logic_vector(3 downto 0);
    r1, e1, clk: in std_logic;
    SEL: out std_logic_vector(3 downto 0));
    
end component;

component registrador16 is port(
    
    S: in std_logic_vector(15 downto 0);
    r1, enter, clk: in std_logic;
    play: out std_logic_vector(15 downto 0));
    
end component;

-- signals padronizados. Favor utilizar estes.

signal mx_hex7, mx_hex6, mx_hex5, mx_hex4, mx_2hex3, mx_1hex2: std_logic_vector(3 downto 0);
signal mx_1hex3, mx_2hex2, mx_1hex1, mx_2hex1, mx_1hex0, mx_2hex0: std_logic_vector(3 downto 0);
signal mxsel_msb, mxsel_lsb: std_logic_vector(3 downto 0);
signal E2_and_X0, notE1_or_R1, enable_left, enable_right: std_logic; 
signal saida_rom0, saida_rom1, saida_rom2, saida_rom3: std_logic_vector(79 downto 0);
signal sel_mxledr: std_logic_vector(1 downto 0);
signal termo: std_logic_vector(15 downto 0);
signal pisca, mx_time_left, mx_time_right, mx_sqoutl, mx_sqoutr, mx_trm: std_logic_vector(8 downto 0);
signal sel, X: std_logic_vector(3 downto 0);
signal seq_out_left, seq_out_right, penalty: std_logic_vector(7 downto 0);
signal T_left_BCD, T_right_BCD, T_left_out, T_right_out: std_logic_vector(7 downto 0);
signal end_time_left, end_time_right, not_entl, not_entr: std_logic;
signal control_left, control_right: std_logic;
signal sel_cnt: std_logic_vector(1 downto 0);
signal left_penalty, right_penalty: std_logic_vector(7 downto 0); 
signal S: std_logic_vector(79 downto 0);
signal mux_ctrlleft, mux_ctrlright, saida_load_left, saida_load_right: std_logic_vector(7 downto 0);
signal play_left, play_right: std_logic_vector(15 downto 0);
signal SWleft, SWRight: std_logic_vector(15 downto 0);


begin

-- declaracao de ports

    end_game <= end_time_left or end_time_right;

    -- cont_time
        not_entl <= not enter_left;
        not_entr <= not enter_right;
        
        enable_left <= e4 or (e3 and not_entl);
        enable_right <= e4 or (e3 and not_entr);
        
    -- displayers HEX
        E2_and_X0 <= E2 and X(0);
        notE1_or_R1 <= not(E1 or R1);

        mxsel_lsb <= "00" & sel(1 downto 0);
        mxsel_msb <= "00" & sel(3 downto 2);
        
    -- displayers LEDR
        sel_mxledr <= (E5 or E6) & ((E2 and not(X(0))) or E6);

        mx_sqoutl <= seq_out_left & '0';
        mx_sqoutr <= '0' & seq_out_right;
        
        mx_trm <= "00" & termo(15 downto 9);

        mx_time_left <= pisca when end_time_left = '0' else "000000000";
        mx_time_right <= pisca when end_time_right = '0' else "000000000";
        
        pisca <= CLK_1Hz & CLK_1Hz & CLK_1Hz & CLK_1Hz & CLK_1Hz & CLK_1Hz & CLK_1Hz & CLK_1Hz & CLK_1Hz;
    
    -- registrador16 
        swleft <= sw(17 downto 10) & S(79 downto 72);
        swright <= sw(7 downto 0) & S(39 downto 32);

-- registrador16

regis16_left: registrador16 port map (S => SWleft, enter => not_entl, r1 => r1, clk => clk, play => play_left);

regis16_right: registrador16 port map (S => SWright, enter => not_entl, r1 => r1, clk => clk, play => play_right);

-- comparador

compara_left: comparador port map (in0 => play_left(15 downto 8), in1 => play_left(7 downto 0), S => control_left);

compara_right: comparador port map (in0 => play_right(15 downto 8),in1 => play_right(7 downto 0),S => control_right);

-- mux penalty

mux_penalty: mux4_1x8 port map (S => sel(1 downto 0), L0 => "00000010", L1 => "00000100",
                                L2 => "00000110", L3 => "00001000", D => penalty);

-- muxes time

penal_left: mux2_1x8 port map (S => control_left, L0 => penalty, L1 => "00000000", D => left_penalty);

penal_right: mux2_1x8 port map (S => control_right, L0 => penalty, L1 => "00000000", D => right_penalty);


step_left: mux2_1x8 port map (S => e4, L0 => "00000001", L1 => left_penalty, D => saida_load_left);

step_right: mux2_1x8 port map (S => e4, L0 => "00000001", L1 => right_penalty, D => saida_load_right);

-- registrador4

regis4: registrador4 port map (S => SW(3 downto 0), r1 => r1, e1 => e1, clk => clk, sel => sel);

-- mux game

fase: mux4_1x80 port map (S => sel(3 downto 2), L0 => saida_rom0, L1 => saida_rom1,
                                L2 => saida_rom2, L3 => saida_rom3, D => S);

-- muxes round

round_left: mux4_1x8 port map (S => sel_cnt, L0 => S(47 downto 40), L1 => S(55 downto 48),
                                L2 => S(63 downto 56), L3 => S(71 downto 64), D => Seq_out_left);

round_right: mux4_1x8 port map (S => sel_cnt, L0 => S(7 downto 0), L1 => S(15 downto 8),
                                L2 => S(23 downto 16), L3 => S(31 downto 24), D => Seq_out_right);

-- cont_time

timer_left: cont_time port map (CLK => CLK, CLK_1Hz => CLK_1Hz, enable => enable_left, 
                                r1 => r1, step => saida_load_left, tc => end_time_left, s => t_left_out);


timer_right: cont_time port map (CLK => CLK, CLK_1Hz => CLK_1Hz, enable => enable_right, 
                                r1 => r1, step => saida_load_right, tc => end_time_right, s => t_right_out);

bcdtimeleft: decbcd port map (input => t_left_out, output => t_left_bcd);
bcdtimeright: decbcd port map (input => t_right_out, output => t_right_bcd);

-- cont_round

round: cont_round port map (CLK => CLK, r1 => r1, e4 => e4, tc => end_round, x => x);

-- cont_seq

sequencia: cont_seq port map (CLK_1Hz => CLK_1Hz, r1 => r1, e5 => e5, e2 => e2, tc => end_sequence, s => sel_cnt);

------ HEX ----------------------------

--usando o decod7seg fornecido, "1111" apaga os displays

--HEX7

mx_hx7: mux2_1x4 port map (notE1_or_R1, "1111", T_left_BCD(7 downto 4), mx_hex7);
d7_hx7: decod7seg port map (mx_hex7, HEX7);

--HEX6

mx_hx6: mux2_1x4 port map(notE1_or_R1, "1111", T_left_BCD(3 downto 0), mx_hex6);
d7_hx6: decod7seg port map(mx_hex6, HEX6);

--HEX5

mx_hx5: mux2_1x4 port map(E2_and_X0, "1111", Seq_out_left(7 downto 4), mx_hex5);
d7_hx5: decod7seg port map(mx_hex5, HEX5);

--HEX4

mx_hx4: mux2_1x4 port map(E2_and_X0, "1111", Seq_out_left(3 downto 0), mx_hex4);
d7_hx4: decod7seg port map(mx_hex4, HEX4);

--HEX3

mx_1hx3: mux2_1x4 port map(E1, "1111", "1100", mx_1hex3); -- 1100 eh J no decod7seg fornecido
mx_2hx3: mux2_1x4 port map(notE1_or_R1, mx_1hex3, T_right_BCD(7 downto 4), mx_2hex3);
d7_hx3: decod7seg port map(mx_2hex3, HEX3);

--HEX2

mx_1hx2: mux2_1x4 port map(E1, "1111", mxsel_msb, mx_1hex2);
mx_2hx2: mux2_1x4 port map(notE1_or_R1, mx_1hex2, T_right_BCD(3 downto 0), mx_2hex2);
d7_hx2: decod7seg port map(mx_2hex2, HEX2);

--HEX1

mx_1hx1: mux2_1x4 port map(E1, "1111", "1101", mx_1hex1); -- 1101 eh L no decod7seg fornecido
mx_2hx1: mux2_1x4 port map(E2_and_X0, mx_1hex1, Seq_out_right(7 downto 4), mx_2hex1);
d7_hx1: decod7seg port map(mx_2hex1, HEX1);

--HEX0

mx_1hx0: mux2_1x4 port map(E1, "1111", mxsel_lsb, mx_1hex0);
mx_2hx0: mux2_1x4 port map(E2_and_X0, mx_1hex0, Seq_out_right(3 downto 0), mx_2hex0);
d7_hx0: decod7seg port map(mx_2hex0, HEX0);


---- ROM's

ROM_0: ROM0 port map(X, saida_rom0);
ROM_1: ROM1 port map(X, saida_rom1);
ROM_2: ROM2 port map(X, saida_rom2);
ROM_3: ROM3 port map(X, saida_rom3);

---- Muxes LEDR

decterm: decoder_termometrico port map (x => x, s => termo);
mxlrmsb: Mux4_1x9 port map(sel_mxledr, "000000000", mx_sqoutl, mx_trm, mx_time_left, LEDR(17 downto 9));
mxlrlsb: Mux4_1x9 port map(sel_mxledr, "000000000", mx_sqoutr, termo(8 downto 0), mx_time_right, LEDR(8 downto 0));


end arc_Data;