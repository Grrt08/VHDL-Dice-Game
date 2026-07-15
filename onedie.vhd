library IEEE;
USE  IEEE.STD_LOGIC_1164.all;

ENTITY onedie IS 
	port (pulse : in std_logic;
			die_value : out std_logic_vector(2 downto 0);
			segs : out std_logic_vector(0 to 6));
END onedie;


ARCHITECTURE operation OF onedie IS
	
	COMPONENT decoder
		port	(c : in std_logic_vector(2 downto 0); 
				 segments : out std_logic_vector(0 to 6));
	END COMPONENT;

	COMPONENT counter -- 1 to 6 counter 
		port	(clk : in std_logic;
				 Q0 : out std_logic; --LSB
				 Q1 : out std_logic;
				 Q2 : out std_logic); --MSB
	END COMPONENT;
	
	signal s0, s1, s2 : std_logic;
	
	BEGIN 
		part2 : counter port map (clk=>pulse, Q0=>s0, Q1=>s1, Q2=>s2);
		part1 : decoder port map (c=>s2 & s1 & s0, segments=>segs);
		
		die_value <= s2 & s1& s0;
END operation;
