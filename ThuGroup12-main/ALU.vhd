----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 24.04.2025 14:01:07
-- Design Name: 
-- Module Name: ALU - Behavioral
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

entity ALU is
  Port ( 
        clk: in std_logic;
        data_1, data_2, data_3: in INTEGER;
        average: out STD_LOGIC_VECTOR(31 downto 0);
        best: out STD_LOGIC_VECTOR(31 downto 0);     
        min: out STD_LOGIC_VECTOR(31 downto 0)      
  );
end ALU;

architecture Behavioral of ALU is
begin
    
    cal: process (clk, data_1, data_2, data_3)
    
    variable A, B, C, temp_average: integer;
    variable temp_best, temp_min: integer;
    
    begin
        A := data_1;
        B := data_2;
        C := data_3;
        
--        temp_average := A;
 -- Calculate values on rising clock edge       
        if rising_edge(clk) then
            -- Finding Average
            if (A = 0 and B = 0 and C = 0) then
                temp_average := 0;
            elsif (A /= 0 and B= 0 and C =0) then
                temp_average := A;
                
            elsif (A = 0 xor B = 0 xor C = 0) then
                temp_average := (A + B + C)/2;
            
            else
                temp_average := (A + B + C)/3;
            end if;
                
                -- Finding Best (minimum value), code is complex due to having to be able handle cases where less than 3 trials have been run (some values will be zero)

            if ((A <= B and A <= C) and ( A /= 0)) or ( B = 0 and C =0) or ( (B = 0 Xor C = 0) and ((A <= B or A <= C) and A/=0))  then
                temp_best := A;
            elsif ((B <= A and B <= C) and B /= 0 ) or (A=0 and C =0) or ((A = 0 Xor C =0) and ((B <= A or B<=C) and A /=0) )then
                temp_best := B;
            else 
                 temp_best := C;
             
                           
            end if;
           
            
            -- Finding Min time
            if (A >= B and A >= C) then
                temp_min := A;
            elsif (B >= A and B >= C) then
                temp_min := B;
            else
                temp_min := C;
            end if;

           
            
            -- Converting integer values to binary (STD_LOGIC_VECTOR)
            average <= std_logic_vector(to_signed(temp_average, 32));
            best <= std_logic_vector(to_signed(temp_best, 32));
            min <= std_logic_vector(to_signed(temp_min, 32));
        end if;
        
    end process;
end Behavioral;
