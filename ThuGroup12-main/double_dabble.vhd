----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 07.05.2025 11:22:52
-- Design Name: 
-- Module Name: double_dabble - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: This module turns 32 Bit binary integer inputs into 32 Bit BCD STD_LOGIC_VECTOR. Uses a double dabble algorithm.
--  Note - this the basis of this code was taken from an online source, however, it has been converted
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


entity double_dabble is
    Port (
        binary_in   : in  STD_LOGIC_VECTOR(31 downto 0);
        bcd_out     : out STD_LOGIC_VECTOR(31 downto 0)  -- 8 BCD digits (4 bits each)
    );
end double_dabble;

architecture Behavioral of double_dabble is
    constant BCD_length: integer := 4;
    constant carry: integer := 3;
begin
    -- Combinational process triggered by any change in binary_in

    process(binary_in)
        variable temp_bcd : UNSIGNED(31 downto 0);
        variable temp_bin : STD_LOGIC_VECTOR(31 downto 0);
    begin
        -- Initialize values
        temp_bcd := (others => '0');
        temp_bin := binary_in;
        
        -- Implement double dabble algorithm
        for i in 0 to 31 loop
            -- Check if any BCD digit is greater than BCD length, add 3 if so
            for j in 0 to 7 loop
                if temp_bcd(BCD_length*j+carry downto BCD_length*j) > BCD_length then
                    temp_bcd(BCD_length*j+carry downto BCD_length*j) := temp_bcd(BCD_length*j+carry downto BCD_length*j) + carry;
                end if;
            end loop;
            
            -- Shift left
            temp_bcd := temp_bcd(30 downto 0) & '0';
            temp_bcd(0) := temp_bin(31);
            temp_bin := temp_bin(30 downto 0) & '0';
        end loop;
        
        -- Directly drive the output with the result
        bcd_out <= STD_LOGIC_VECTOR(temp_bcd);
    end process;
end Behavioral;
