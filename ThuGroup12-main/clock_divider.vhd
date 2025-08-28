----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.03.2025 19:00:57
-- Design Name: 
-- Module Name: clock_divider - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: Standard Clock Divider Component (This code is based on lecture material from ENEL373)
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

entity clock_divider is
    Port ( CLK : in STD_LOGIC;
           UPPERBOUND : in STD_LOGIC_VECTOR (27 downto 0);
           SLOWCLK : out STD_LOGIC);
end clock_divider;

architecture Behavioral of clock_divider is
    signal count: std_logic_vector (27 downto 0) := (others => '0');
    signal dummy: std_logic := '1';
    constant increment: INTEGER := 1;

begin

    SLOWCLK <= dummy;	
    
    process (CLK)
    begin
        if rising_edge(CLK) then
            if count = UPPERBOUND then
                count <= (others => '0');
                dummy <= not dummy;
            else
                count <= std_logic_vector(unsigned(count) + increment);
            end if;
        end if;
    end process;
    
end Behavioral;
