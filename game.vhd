library IEEE;
USE  IEEE.STD_LOGIC_1164.all;

entity game is
	port (clk : in std_logic;
			button : in std_logic;
			disp1 : out std_logic_vector(0 to 6);
         disp2 : out std_logic_vector(0 to 6);
         disp3 : out std_logic_vector(0 to 6);
         disp4 : out std_logic_vector(0 to 6);
         led0  : out std_logic; -- four of a kind
         led1  : out std_logic; -- three of a kind
         led2  : out std_logic);  -- two pairs
end game;

architecture operation of game is

	component fourdice is
		port(clk : in  std_logic;
           pb : in  std_logic;
           segs1 : out std_logic_vector(0 to 6);
           segs2 : out std_logic_vector(0 to 6);
           segs3 : out std_logic_vector(0 to 6);
           segs4 : out std_logic_vector(0 to 6);
           die1_val : out std_logic_vector(2 downto 0);
           die2_val : out std_logic_vector(2 downto 0);
           die3_val : out std_logic_vector(2 downto 0);
           die4_val : out std_logic_vector(2 downto 0));
	end component;
	
	component scorer is 
		port(d1 : in  std_logic_vector(2 downto 0);
           d2 : in  std_logic_vector(2 downto 0);
           d3 : in  std_logic_vector(2 downto 0);
           d4 : in  std_logic_vector(2 downto 0);
           four_of_kind : out std_logic;
           three_of_kind : out std_logic;
           two_pairs : out std_logic);
	end component;
	
	signal die1_sig : std_logic_vector(2 downto 0);
   signal die2_sig : std_logic_vector(2 downto 0);
   signal die3_sig : std_logic_vector(2 downto 0);
   signal die4_sig : std_logic_vector(2 downto 0);
	
	begin 
		dice_roll : fourdice
        port map( clk => clk,
						pb => button,
						segs1 => disp1,
						segs2 => disp2,
						segs3 => disp3,
						segs4 => disp4,
						die1_val => die1_sig,
						die2_val => die2_sig,
						die3_val => die3_sig,
						die4_val => die4_sig);
						
		score : scorer
        port map( d1 => die1_sig,
						d2 => die2_sig,
						d3 => die3_sig,
						d4 => die4_sig,
						four_of_kind  => led0,
						three_of_kind => led1,
						two_pairs     => led2);

end operation;
