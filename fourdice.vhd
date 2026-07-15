library IEEE;
USE  IEEE.STD_LOGIC_1164.all;
library lpm; -- library for counter
use lpm.lpm_components.all;


entity fourdice is
    port	(clk : in std_logic;
			 pb : in std_logic;
			 segs1 : out std_logic_vector(0 to 6);
			 segs2 : out std_logic_vector(0 to 6);
			 segs3 : out std_logic_vector(0 to 6);
			 segs4 : out std_logic_vector(0 to 6);
			 die1_val : out std_logic_vector(2 downto 0);
			 die2_val : out std_logic_vector(2 downto 0);
			 die3_val : out std_logic_vector(2 downto 0);
			 die4_val : out std_logic_vector(2 downto 0));
end fourdice;
	

architecture operation of fourdice is
	
	component onedie is 
		port (pulse: in std_logic;
				die_value: out std_logic_vector(2 downto 0);
				segs: out std_logic_vector(0 to 6));
	end component;
	
	
	signal dclk1, dclk2, dclk3, dclk4 : std_logic;
	signal dp1, dp2, dp3, dp4 : std_logic;
	
	begin 
		delay1 : lpm_counter generic map(lpm_width=>4) port map (clock=>clk, cout=>dclk1);
		delay2 : lpm_counter generic map(lpm_width=>5) port map (clock=>clk, cout=>dclk2);
		delay3 : lpm_counter generic map(lpm_width=>7) port map (clock=>clk, cout=>dclk3);
		delay4 : lpm_counter generic map(lpm_width=>9) port map (clock=>clk, cout=>dclk4);
		
		dp1 <= dclk1 and not pb;
		dp2 <= dclk2 and not pb;
		dp3 <= dclk3 and not pb;
		dp4 <= dclk4 and not pb;
		
		dice1 : onedie port map(pulse => dp1, die_value => die1_val, segs => segs1);
		dice2 : onedie port map(pulse => dp2, die_value => die2_val, segs => segs2);
		dice3 : onedie port map(pulse => dp3, die_value => die3_val, segs => segs3);
		dice4 : onedie port map(pulse => dp4, die_value => die4_val, segs => segs4);
end operation;
