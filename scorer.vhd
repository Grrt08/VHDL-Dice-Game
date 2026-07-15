library IEEE;
USE  IEEE.STD_LOGIC_1164.all;

entity scorer is
	port( d1 : in std_logic_vector(2 downto 0);
			d2 : in std_logic_vector(2 downto 0);
			d3 : in std_logic_vector(2 downto 0);
			d4 : in std_logic_vector(2 downto 0);
			four_of_kind : out std_logic; --LEDR0
			three_of_kind : out std_logic; --LEDR1
			two_pairs : out std_logic); --LEDR2
end scorer;

architecture operation of scorer is
	begin 
	process(d1, d2, d3, d4)
		begin 
			if (d1=d2 and d2=d3 and d3=d4) then 
				four_of_kind <= '1';
				three_of_kind <= '0';
				two_pairs <= '0';
			elsif (d1=d2 and d2=d3) or (d1=d2 and d2=d4) or (d1=d3 and d3=d4) or (d2=d3 and d3=d4) then
				four_of_kind <= '0';
				three_of_kind <= '1';
				two_pairs <= '0';
			 elsif ((d1=d2) and (d3=d4)) or ((d1=d3) and (d2=d4)) or ((d1=d4) and (d2=d3)) then
				four_of_kind <= '0';
				three_of_kind <= '0';
				two_pairs <= '1';
			else 
				four_of_kind <= '0';
				three_of_kind <= '0';
				two_pairs <= '0';
			end if;
		end process;
	end operation;
