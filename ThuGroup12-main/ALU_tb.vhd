----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.04.2025 14:15:31
-- Design Name: 
-- Module Name: ALU_tb - Behavioral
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

entity ALU_tb is
--  Port ( );
end ALU_tb;

architecture Behavioral of ALU_tb is
    -- Inputs
    signal data_1 : INTEGER;
    signal data_2 : INTEGER;
    signal data_3 : INTEGER;
    
    -- Outputs
    signal average : std_logic_vector(31 downto 0);
    signal best : std_logic_vector(31 downto 0);
    signal min : std_logic_vector(31 downto 0);
    
    -- For simulation display - converted to integer
    signal avg_int, best_int, min_int : integer;
    
    --Clk
    signal clk : STD_LOGIC := '0';
begin
    -- Instantiate the ALU entity
    clk <= not clk after 5ns;
    
    inst_ALU : entity work.ALU(Behavioral)
        port map(clk => clk, data_1 => data_1, data_2 => data_2, data_3 => data_3, average => average, best => best, min => min);
    
    -- Convert outputs to integer for easier viewing in waveform
    avg_int <= to_integer(unsigned(average));
    best_int <= to_integer(unsigned(best));
    min_int <= to_integer(unsigned(min));
    
    -- Apply test cases
    stimulus: process
    begin
        -- Initial wait
        data_1 <= 0;
        data_2 <= 0;
        data_3 <= 0;
        
        wait for 20 ns;
        
        data_1 <= 10;  -- 10
        data_2 <= 20;  -- 20
        data_3 <= 30;  -- 30 
        wait for 20 ns;
        
--        data_1 <= X"00000019";  -- 25 
--        data_2 <= X"00000019";  -- 25 
--        data_3 <= X"0000001E";  -- 30 
--        wait for 20 ns;
        
        --data_3 <= X"00000019";  -- 25 
        --data_2 <= X"00000019";  -- 25  
        --wait for 20 ns;
        
        wait;
    end process;
end Behavioral;
