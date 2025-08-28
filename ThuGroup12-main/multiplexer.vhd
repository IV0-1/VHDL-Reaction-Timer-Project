----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.03.2025 21:57:12
-- Design Name: 
-- Module Name: multiplexer - Behavioral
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

entity multiplexer is
    Port ( SELECTED_DISPLAY : in STD_LOGIC_VECTOR(2 downto 0);
           MESSAGE : in STD_LOGIC_VECTOR(31 downto 0);
           BCD : out STD_LOGIC_VECTOR(3 downto 0);
           DP : out STD_LOGIC );
end multiplexer;

architecture Behavioral of multiplexer is
begin

    DP_CONTROL: process (SELECTED_DISPLAY, MESSAGE)
    begin
        DP <= '1';
        if MESSAGE = "11111111111111111111111111111000" then
            if (SELECTED_DISPLAY = "000") then
                DP <= '0';
            end if;
    
        elsif MESSAGE = "11111111111111111111111111111100" then
            if (SELECTED_DISPLAY = "000" or SELECTED_DISPLAY = "001") then
                DP <= '0';
            end if;

        elsif MESSAGE = "11111111111111111111111111111110" then
            if (SELECTED_DISPLAY = "000" or SELECTED_DISPLAY = "001" or SELECTED_DISPLAY = "010") then
                DP <= '0';
            end if;
        else
            DP <= '1';
        end if;
    end process;
    
    BCD_DECODE: process (SELECTED_DISPLAY, MESSAGE)
    begin
        if (MESSAGE /= "11111111111111111111111111111000" AND MESSAGE /= "11111111111111111111111111111100" AND MESSAGE /= "11111111111111111111111111111110") then
            case SELECTED_DISPLAY is
                when "000" => BCD <= MESSAGE(3 downto 0);
                when "001" => BCD <= MESSAGE(7 downto 4);
                when "010" => BCD <= MESSAGE(11 downto 8);
                when "011" => BCD <= MESSAGE(15 downto 12);
                when "100" => BCD <= MESSAGE(19 downto 16);
                when "101" => BCD <= MESSAGE(23 downto 20);
                when "110" => BCD <= MESSAGE(27 downto 24);
                when "111" => BCD <= MESSAGE(31 downto 28);
                when others => BCD <= (others => '0');
            end case;
        else 
            BCD <= "1111";
        end if;
    end process;

end Behavioral;
