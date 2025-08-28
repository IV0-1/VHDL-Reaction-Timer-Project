----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 03.05.2025 17:10:35
-- Design Name: 
-- Module Name: circular_buffer - Behavioral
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
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity circular_buffer is
    Port (
            RECORDED_TIME : in STD_LOGIC_VECTOR (31 downto 0);
            BUFFER_EN: in std_logic;
            BUFFER_RESET: in std_logic;
            data_1: out STD_LOGIC_VECTOR (31 downto 0);
            data_2: out STD_LOGIC_VECTOR (31 downto 0);
            data_3: out STD_LOGIC_VECTOR (31 downto 0)
     );
end circular_buffer;


architecture Behavioral of circular_buffer is

signal temp_1, temp_2, temp_3 : std_logic_vector (31 downto 0);

begin

    buffer1: process(BUFFER_EN, BUFFER_RESET, RECORDED_TIME)
    begin
                
            if (BUFFER_RESET = '1') then
                temp_1 <= (others => '0');
                temp_2 <= (others => '0');
                temp_3 <= (others => '0');
            -- entering new data point and shifting data    
            elsif BUFFER_EN'event and BUFFER_EN = '1' then
                temp_1 <= RECORDED_TIME;                 
                temp_2 <= temp_1;
                temp_3 <= temp_2;
            
            end if;
                 
   end process;
    --renaming data points
    data_1 <= temp_1;
    data_2 <= temp_2;
    data_3 <= temp_3;
    
end Behavioral;
