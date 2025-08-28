----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.03.2025 19:03:33
-- Design Name: 
-- Module Name: anode_decoder - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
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

entity anode_decoder is
Port (
    DISPLAY_SELECTED: in STD_LOGIC_VECTOR (2 downto 0);
    ANODE: out STD_LOGIC_VECTOR (7 downto 0)
);
end anode_decoder;

architecture Behavioral of anode_decoder is
begin    
    process(DISPLAY_SELECTED) is
    begin
        ANODE <= "11111111"; -- turning all displays turned off
        case (DISPLAY_SELECTED) is
            when "000" => ANODE <= "11111110";
            when "001" => ANODE <= "11111101";
            when "010" => ANODE <= "11111011";
            when "011" => ANODE <= "11110111";
            when "100" => ANODE <= "11101111";
            when "101" => ANODE <= "11011111";
            when "110" => ANODE <= "10111111";
            when "111" => ANODE <= "01111111"; 
            when others => NULL;
        end case;
    end process;
end Behavioral;
