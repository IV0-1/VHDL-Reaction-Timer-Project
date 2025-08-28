----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.03.2025 19:08:51
-- Design Name: 
-- Module Name: cascader - Behavioral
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

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity cascader is
    Port (
        EN : in STD_LOGIC; 
        RESET: in STD_LOGIC; 
        INCREMENT: in STD_LOGIC;
        COUNT: out STD_LOGIC_VECTOR (3 downto 0); -- For 0 to 9 cycle
        TICK: out STD_LOGIC
    );
end cascader;

architecture Behavioral of cascader is

    signal temp_count: STD_LOGIC_VECTOR(3 downto 0) := "0000";
    signal temp_tick: STD_LOGIC := '0';

begin

    process (RESET, INCREMENT)
    begin
        if RESET = '1' then -- Asynchronous reset
            temp_count <= "0000";
            temp_tick <= '0';
        elsif rising_edge(INCREMENT) then -- Clocked process
            if EN = '1' then
                if temp_count = "1001" then -- "1001 = 9"
                    temp_count <= "0000";
                    temp_tick <= '1';
                else
                    temp_count <= std_logic_vector(unsigned(temp_count) + 1); -- Increment internal clock by 1
                    temp_tick <= '0'; -- No Increment so no tick
                end if;
                 -- Incremented so generate tick
            
                
            end if;
        end if; -- End of clocked process

        COUNT <= temp_count;
        TICK <= temp_tick;
    end process;
    
end Behavioral;
