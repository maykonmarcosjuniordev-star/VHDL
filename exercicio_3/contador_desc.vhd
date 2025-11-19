library ieee;
use ieee.std_logic_1164.all;
use IEEE.std_logic_arith.all; 
use IEEE.std_logic_unsigned.all;
entity contador_desc is port (
	CLK: in std_logic;
	set: in std_logic;
	min: out std_logic;
	S1, S0: out std_logic_vector(6 downto 0)
	);
end contador_desc;

architecture behv of contador_desc is
  signal mini: std_logic;
  signal cnt: std_logic_vector(6 downto 0) := "0010011";
  
  component bin7seg99 is
    port (
        binaryin: in std_logic_vector (6 downto 0);
        hex1, hex0: out std_logic_vector (6 downto 0)
    );
  end component;
begin
  process(CLK, set)
  begin
    if (set = '1') then
      cnt <= "0010011";
      mini <= '0';
    elsif (CLK'event and CLK = '1') then	
      cnt <= cnt - "0000001";
      if (cnt = "0000001") then
       mini <= '1';
      else
       mini <= '0';
      end if;
    end if;
  end process;
  min <= mini;
  hexo: bin7seg99 port map (binaryin => cnt, hex1 => S1, hex0 => S0);
end behv;