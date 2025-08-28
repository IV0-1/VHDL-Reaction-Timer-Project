----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07.05.2025 11:37:17
-- Design Name: 
-- Module Name: bcd_to_integer - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: A mdoule which converts a 32 bit STD_LOGIC_VECTOR containing BCD values into an INTEGER output.
-- Note - this the basis of this code was taken from an online source, however, it has been converted
-- from a 64 bit doubledabble and edited heavily to ensure that it works in the reaction timer system.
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

entity bcd_to_integer is
    Port (
        bcd_in      : in  STD_LOGIC_VECTOR(31 downto 0);  -- 8 BCD digits (4 bits each)
        int_out     : out INTEGER range 0 to 99999999      -- Output integer
    );
end bcd_to_integer;

architecture Behavioral of bcd_to_integer is

    constant digit2_multiplier : INTEGER := 1000000;
    constant digit3_multiplier : INTEGER := 100000;
    constant digit4_multiplier : INTEGER := 10000;
    constant digit5_multiplier : INTEGER := 1000;
    constant digit6_multiplier : INTEGER := 100;
    constant digit7_multiplier : INTEGER := 10;
    constant digit8_multiplier : INTEGER := 1;
    
begin
    process(bcd_in)
        variable temp_int : INTEGER range 0 to 99999999;
        variable digit2, digit3, digit4, digit5, digit6, digit7, digit8 : INTEGER range 0 to 9;
    begin
        -- Extract each BCD digit into its own variable
        -- Digit1 is the most significant (leftmost)
        -- Digit1 is not included as this is reserved for the Letter associatied to the Printing State
        
        digit2 := to_integer(unsigned(bcd_in(27 downto 24)));
        digit3 := to_integer(unsigned(bcd_in(23 downto 20)));
        digit4 := to_integer(unsigned(bcd_in(19 downto 16)));
        digit5 := to_integer(unsigned(bcd_in(15 downto 12)));
        digit6 := to_integer(unsigned(bcd_in(11 downto 8)));
        digit7 := to_integer(unsigned(bcd_in(7 downto 4)));
        digit8 := to_integer(unsigned(bcd_in(3 downto 0))); -- Least significant (rightmost)
        
        -- Calculate the integer value 
        temp_int := 
                    digit2 * digit2_multiplier +
                    digit3 * digit3_multiplier +
                    digit4 * digit4_multiplier +
                    digit5 * digit5_multiplier +
                    digit6 * digit6_multiplier +
                    digit7 * digit7_multiplier +
                    digit8 * digit8_multiplier;
        
        -- Output the converted integer immediately
        int_out <= temp_int;
    end process;
end Behavioral;
