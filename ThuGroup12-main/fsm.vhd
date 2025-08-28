----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.03.2025 19:16:14
-- Design Name: 
-- Module Name: fsm - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: Finite State Machine for Reaction Timer Project 
-- The basis for this code was from the ENEL 373 lectures (the overall structure), however it has been heavily changed, adding condidtions and adding different states
-- and changing the output sent to the displays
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


entity fsm is
    Port ( clk, rst : in STD_LOGIC;
         BUFFER_EN, BUFFER_RESET: out STD_LOGIC;
         AVG_TIME, BEST_TIME, MIN_TIME: in STD_LOGIC_VECTOR (31 downto 0);
         BTNC : in STD_LOGIC;
         BTNU: in STD_LOGIC;
         BTND: in STD_LOGIC;
		 BTNL: in STD_LOGIC;
		 BTNR: in STD_LOGIC;
         COUNT_1,COUNT_2,COUNT_3,COUNT_4,COUNT_5,COUNT_6,COUNT_7,COUNT_8: in STD_LOGIC_VECTOR (3 downto 0);
         counter_en, counter_rst : out STD_LOGIC;   
         message : out STD_LOGIC_VECTOR (31 downto 0);  -- each nibble of message represent one character or digit on a 7 segment display.
         RECORDED_TIME: out STD_LOGIC_VECTOR (31 downto 0);
         RANDOM_INT: in integer range 100 to 800);
end fsm;

architecture Behavioral of fsm is

    type state_type is (warning_3, warning_2, warning_1, counting, printing, error, average, best, slowest, reset);
    signal current_state, next_state : state_type := warning_3;
    
    constant T1: natural := 1000 ;
    constant debounce_t: natural := 400;
    constant debounce_t2: natural := 250;
    
    signal t: natural range 0 to T1-1;
   
    --Signals for Random Times
    signal random_time_3to2: integer range 100 to T1-200 := 500; -- intialising random times
    signal random_time_2to1: integer range 100 to T1-200 := 600;
    signal random_time_1toc: integer range 100 to T1-200 := 700;
    
    --Signals to save previous state
    signal prev_state : state_type := warning_3;


begin

    STATE_REGISTER: process (clk)
    begin
        if (rising_edge(clk)) then
            if (rst = '1') then
                current_state <= warning_3;
                prev_state <= warning_3;

            else
                prev_state <= current_state;
                current_state <= next_state;
            end if;
        end if;
    end process;
-- sends outputs to display modules to display for each state
    OUTPUT_DECODE: process (current_state, COUNT_8, COUNT_7, COUNT_6, COUNT_5, COUNT_4, COUNT_3, COUNT_2, COUNT_1)
    begin
        case (current_state) is
            when warning_3 =>
                counter_en <= '0';
                counter_rst <= '1';
                BUFFER_RESET <= '0';
--                random_time_3to2 <= RANDOM_INT;
                message <= "11111111111111111111111111111110"; -- to modify to show three dots
            
            when warning_2 =>
                counter_en <= '0';
                counter_rst <= '0';
--                random_time_2to1 <= RANDOM_INT;
                message <= "11111111111111111111111111111100"; -- to modify to show two dots
            
            when warning_1 =>
                counter_en <= '0';
                counter_rst <= '0';
                BUFFER_EN <= '0';
--                random_time_1toc <= RANDOM_INT;
                message <= "11111111111111111111111111111000"; -- to modify to show one dots
            
            when counting =>
                counter_en <= '1';
                counter_rst <= '0';
                BUFFER_EN <= '0';
                RECORDED_TIME (31 downto 0)<= COUNT_8 & COUNT_7 & COUNT_6 & COUNT_5 & COUNT_4 & COUNT_3 & COUNT_2 & COUNT_1 ;
                message(31 downto 0)<=  COUNT_8 & COUNT_7 & COUNT_6 & COUNT_5 & COUNT_4 & COUNT_3 & COUNT_2 & COUNT_1 ;
  
            when printing =>
                counter_en <= '0';
                counter_rst <= '0';
                BUFFER_EN <= '1';
                RECORDED_TIME (31 downto 0)<= COUNT_8 & COUNT_7 & COUNT_6 & COUNT_5 & COUNT_4 & COUNT_3 & COUNT_2 & COUNT_1 ;
                message(31 downto 0) <=  COUNT_8 & COUNT_7 & COUNT_6 & COUNT_5 & COUNT_4 & COUNT_3 & COUNT_2 & COUNT_1 ;
            
            when error =>
                message <= "11111111111111111111111010101010"; -- __________Err
                BUFFER_EN <= '0';
                COUNTER_EN <= '0';
                COUNTER_RST <= '0';
                
            when average =>
                counter_en <= '0';
                counter_rst <= '0';
                BUFFER_EN <= '0';
                message(27 downto 0) <= AVG_TIME(27 downto 0);
                message(31 downto 28) <= "1011";
                
            when best =>
                counter_en <= '0';
                counter_rst <= '0'; 
                BUFFER_EN <= '0';
                message(27 downto 0) <= BEST_TIME(27 downto 0);
                message(31 downto 28) <= "1100";          
            when slowest =>
                counter_en <= '0';
                counter_rst <= '0';
                BUFFER_EN <= '0';
                message(27 downto 0) <= MIN_TIME(27 downto 0);
                message(31 downto 28) <= "1101";
            when reset =>
                BUFFER_EN <= '0';
                BUFFER_RESET <= '1';
                message <= "10101111111111111111111111111111"; -- r__________
            
            when others =>
                counter_en <= '0';
                counter_rst <= '1';
                BUFFER_EN <= '0';
                message <= X"00000000";
        end case;
    end process;
    -- changes states based on inputs and next state
    NEXT_STATE_DECODE: process (current_state, t, BTNC, BTNU, BTND, BTNR, BTNL)
    begin
        case (current_state) is
            when warning_3 =>
                if BTNC = '1' and t > debounce_t2  then
                    next_state <= error;
                elsif t >= random_time_3to2 or t >= T1-100 then
                    next_state <= warning_2;
                else
                    next_state <= warning_3;
                end if;
            when warning_2 =>
                if BTNC = '1'  then
                    next_state <= error;
                elsif t >= random_time_2to1 OR t >= T1-100 then
                    next_state <= warning_1;
                else
                    next_state <= warning_2;
                end if;
            when warning_1 =>
                if BTNC = '1' then
                    next_state <= error;
                elsif t >= random_time_1toc OR t >= T1-100 then
                    next_state <= counting;
                else
                    next_state <= warning_1;
                end if;
            
            when counting =>
                if BTNC = '1' then
                    next_state <= printing;
                else
                    next_state <= counting;
                end if;
            --controls different screen options from print state
            when printing =>
                
                if BTNC = '1' and t > debounce_t then
                    next_state <= warning_3;
                
                elsif BTNU = '1' and t > debounce_t  then
                    next_state <= slowest;
                
                elsif BTNR = '1' and t > debounce_t  then
                    next_state <= average;
                
                elsif BTND = '1' and t > debounce_t  then
                    next_state <= best;
                    
                elsif BTNL = '1' and t > debounce_t  then
                    next_state <= reset;
                        
                else
                    next_state <= printing;
                end if;
             --controls different screen options from averaging state
             when average =>
                
                if BTNC = '1' and t > debounce_t then
                        next_state <= warning_3;
                
                elsif BTNU = '1' and t > debounce_t  then
                    next_state <= slowest;
                
                elsif BTNR = '1' and t > debounce_t  then
                    next_state <= average;
                
                elsif BTND = '1' and t > debounce_t  then
                    next_state <= best;
                    
                elsif BTNL = '1' and t > debounce_t  then
                    next_state <= reset;
                
                else
                    next_state <= average;
                  end if;
             --controls different screen options from best time state     
             when best =>
                if BTNC = '1' and t > debounce_t then
                    next_state <= warning_3;
                
                elsif BTNU = '1' and t > debounce_t  then
                    next_state <= slowest;
                
                elsif BTNR = '1' and t > debounce_t  then
                    next_state <= average;
                
                elsif BTND = '1' and t > debounce_t  then
                    next_state <= best;
                    
                elsif BTNL = '1' and t > debounce_t  then
                    next_state <= reset;
                    
                else
                    next_state <= best;
                  end if;
                --controls different screen options from slowest time state
              when slowest =>
                if BTNC = '1' and t > debounce_t then
                    next_state <= warning_3;
                
                elsif BTNU = '1' and t > debounce_t  then
                    next_state <= slowest;
                
                elsif BTNR = '1' and t > debounce_t  then
                    next_state <= average;
                
                elsif BTND = '1' and t > debounce_t  then
                    next_state <= best;
                    
                elsif BTNL = '1' and t > debounce_t  then
                    next_state <= reset;
                       
                else
                    next_state <= slowest;
                end if;
             -- controls reset state     
             when reset =>
                 if BTNC = '1'  and t > debounce_t then
                        next_state <= warning_3;
                    else
                        next_state <= reset;
                  end if;
              -- controls error state      
             when error =>
                 if BTNC = '1' and t > debounce_t  then
                        next_state <= warning_3;
                    else
                        next_state <= error;
                  end if;         
            
            when others =>
                next_state <= current_state;
        end case;
    end process;

-- FSM timer
    TIMER: process (clk)
    begin
        if rising_edge(clk) then
            if current_state /= next_state then
                t <= 0;
            elsif t /= T1-1 then
                t <= t + 1;
            end if;
        end if;
    end process;

    -- updates the psuedo random numbers for random timing between warning states
        RANDOM_UPDATE: process(clk)
    begin
        if rising_edge(clk) then
            -- Reset condition
            if rst = '1' then
                random_time_3to2 <= RANDOM_INT;  -- Initialize with first random value
            
            elsif (prev_state /= warning_3 and current_state = warning_3) then
                random_time_3to2 <= RANDOM_INT;
                
            elsif (prev_state /= warning_2 and current_state = warning_2) then
                random_time_2to1 <= RANDOM_INT;
                
            elsif (prev_state /= warning_1 and current_state = warning_1) then
                random_time_1toc <= RANDOM_INT;
            end if;
        end if;
    end process;

end Behavioral;

