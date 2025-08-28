----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.03.2025 19:03:58
-- Design Name: 
-- Module Name: bcd_to_7seg - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: converts bcd from messages to turn on the different segments to 
-- represent numbers and letters
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------
library IEEE; 
use IEEE.STD_LOGIC_1164.ALL; 
entity bcd_to_7seg is 
	port ( bcd : in STD_LOGIC_VECTOR (0 to 3);
	    
		DP : out STD_LOGIC;
		CA: out STD_LOGIC;
		CB: out STD_LOGIC;
		CC: out STD_LOGIC;
		CD: out STD_LOGIC;
		CE: out STD_LOGIC;
		CF: out STD_LOGIC;
		CG: out std_logic
);
 
end bcd_to_7seg; 
architecture Behavioral of bcd_to_7seg is 

signal seg : STD_LOGIC_VECTOR (6 downto 0);


begin 
	
	process (bcd) is 
	begin 
	case (bcd) is 
		when "0000" => seg(6 downto 0) <= "0000001"; -- 0 
		when "0001" => seg(6 downto 0) <= "1001111"; -- 1 
		when "0010" => seg(6 downto 0) <= "0010010"; -- 2 
		when "0011" => seg(6 downto 0) <= "0000110"; -- 3 
		when "0100" => seg(6 downto 0) <= "1001100"; -- 4 
		when "0101" => seg(6 downto 0) <= "0100100"; -- 5    
		when "0110" => seg(6 downto 0) <= "0100000"; -- 6    
		when "0111" => seg(6 downto 0) <= "0001111"; -- 7    
		when "1000" => seg(6 downto 0) <= "0000000"; -- 8 
		when "1001" => seg(6 downto 0) <= "0000100"; -- 9 
		
		when "1010" => seg(6 downto 0) <= "1111010"; -- r 
		when "1011" => seg(6 downto 0) <= "0001000"; -- A for Average 
		when "1100" => seg(6 downto 0) <= "1100000"; -- b for Best 
		when "1101" => seg(6 downto 0) <= "0100100"; -- S for slowest "1110" => seg(0 to 6) <=  --when "1111" => seg(0 to 6) <=  
		when "1110" => seg(6 downto 0) <= "0110000"; -- E 
		
		when "1111" => seg(6 downto 0) <= "1111111"; -- Blank
		when others => seg(6 downto 0) <= "1111111"; 
	end case; 
	end process;   

CA <= seg(6);
CB <= seg(5);
CC <= seg(4);
CD <= seg(3);
CE <= seg(2);
CF <= seg(1);
CG <= seg(0);
	
end Behavioral; 
