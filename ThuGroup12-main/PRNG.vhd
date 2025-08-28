----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 29.04.2025 16:01:46
-- Design Name: 
-- Module Name: PRNG - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: A Psuedo Random Number Generator which generates and outputs a RANDOM integer from a predetermined seed.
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
use IEEE.NUMERIC_STD.ALL;

entity PRNG is
    Port ( clk : in STD_LOGIC;
           RANDOM_INT : out integer range 100 to 800);
end PRNG;

architecture Behavioral of PRNG is

    constant multiplier: INTEGER := 4;
    signal seed: STD_LOGIC_VECTOR(7 downto 0):= "10111000"; --Intial Value for Max amount of random numbers
begin

    randomise: process(clk)
    
    begin
        if rising_Edge(clk) then
            seed(0) <= seed(7) XOR seed(5) XOR seed(4) XOR seed(3);
            seed(1) <= seed(0);
            seed(2) <= seed(1);
            seed(3) <= seed(2);
            seed(4) <= seed(3);
            seed(5) <= seed(4);
            seed(6) <= seed(5);
            seed(7) <= seed(6);
        end if;  
    end process randomise;
    
    RANDOM_INT <= (to_integer(unsigned(seed)) * multiplier); --Converts STD_LOGIC_VECTOR to INT for convenient understanding through different modules


end Behavioral;
