----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.03.2025 19:01:49
-- Design Name: 
-- Module Name: display_selector - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: Chooses display from the 8 Seven Segment displays on the FPGA Board 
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

entity display_selector is
    Port ( DISPLAY_CLOCK : in STD_LOGIC;
           CURRENT_DISPLAY : out std_logic_vector (2 downto 0) := "000");
end display_selector;

architecture Behavioral of display_selector is
    signal count_tmp: std_logic_vector (2 downto 0) := "000";
    constant increment: INTEGER := 1;
    
begin

    process (DISPLAY_CLOCK)
    begin
        if rising_edge(DISPLAY_CLOCK) then
            if count_tmp = "111" then -- reset the counter when it gets to 8 and loops around to the left most display.
                count_tmp <= "000";
            else
                count_tmp <= std_logic_vector(unsigned(count_tmp) + increment);
            end if;
        end if;         
    end process;
    
    CURRENT_DISPLAY <= count_tmp (2 downto 0);
    
end Behavioral;
