----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.03.2025 17:42:57
-- Design Name: 
-- Module Name: reaction_timer - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: This is top level module for our ENEL373 Project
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


entity reaction_timer is
  Port (CLK100MHZ: in STD_LOGIC;
        AN: out STD_LOGIC_VECTOR (7 downto 0);
		DP: out STD_LOGIC;
		CA: out STD_LOGIC;
		CB: out STD_LOGIC;
		CC: out STD_LOGIC;
		CD: out STD_LOGIC;
		CE: out STD_LOGIC;
		CF: out STD_LOGIC;
		CG: out STD_LOGIC;
		BTNC: in STD_LOGIC;
		BTNU: in STD_LOGIC;
		BTND: in STD_LOGIC;
		BTNL: in STD_LOGIC;
		BTNR: in STD_LOGIC
        );
end reaction_timer;

architecture Behavioral of reaction_timer is

--Signals for display counter
signal DISPLAY_CLOCK: STD_LOGIC;
signal DISPLAY_UPPERBOUND: STD_LOGIC_VECTOR (27 downto 0) := "0000000000000001111110100000";

--Signals for Finite State Machine
signal FSM_CLOCK: STD_LOGIC;
signal FSM_UPPERBOUND: STD_LOGIC_VECTOR (27 downto 0) := "0000000000001100001101010000";
signal COUNT_1: STD_LOGIC_VECTOR (3 downto 0);
signal COUNT_2: STD_LOGIC_VECTOR (3 downto 0);
signal COUNT_3: STD_LOGIC_VECTOR (3 downto 0);
signal COUNT_4: STD_LOGIC_VECTOR (3 downto 0);
signal COUNT_5: STD_LOGIC_VECTOR (3 downto 0);
signal COUNT_6: STD_LOGIC_VECTOR (3 downto 0);
signal COUNT_7: STD_LOGIC_VECTOR (3 downto 0);
signal COUNT_8: STD_LOGIC_VECTOR (3 downto 0);
signal COUNTER_EN_FSM: STD_LOGIC;
signal COUNTER_RST_FSM: STD_LOGIC;
signal MESSAGE_FSM: STD_LOGIC_VECTOR (31 downto 0);
signal RECORDED_TIME: STD_LOGIC_VECTOR (31 downto 0);
signal BUFFER_EN: STD_LOGIC;
signal BUFFER_RESET: STD_LOGIC;

--Signals for Dispaly Selector
signal CURRENT_DISPLAY: STD_LOGIC_VECTOR (2 downto 0) := "000";

--Signals for Cascaders
signal TICK_1: STD_LOGIC;
signal TICK_2: STD_LOGIC;
signal TICK_3: STD_LOGIC;
signal TICK_4: STD_LOGIC;
signal TICK_5: STD_LOGIC;
signal TICK_6: STD_LOGIC;
signal TICK_7: STD_LOGIC;
signal TICK_8: STD_LOGIC;

--Signals for anode_decoder
-- (None)

--Signals for multiplexer
-- (None)

--Signals for BCD_TO_7SEG 
signal SEGMENT: STD_LOGIC_VECTOR (3 downto 0) := "0000";

--signal SEGMENT_DP: STD_LOGIC;
--(None)

--Signals for PRNG
signal RANDOM_INT: integer range 0 to 2000;
signal PRNG_CLOCK: STD_LOGIC;
signal PRNG_UPPERBOUND: STD_LOGIC_VECTOR (27 downto 0) := "0000000000000000001111010000"; 

--Signals for ALU
signal average: STD_LOGIC_VECTOR(31 downto 0);
signal best: STD_LOGIC_VECTOR(31 downto 0);
signal min: STD_LOGIC_VECTOR(31 downto 0);

--Signals for Int to BCD
signal average_BCD: STD_LOGIC_VECTOR (31 downto 0);
signal best_BCD: STD_LOGIC_VECTOR (31 downto 0);
signal min_BCD: STD_LOGIC_VECTOR (31 downto 0);

--Signals for Circular Buffer
signal data_1: STD_LOGIC_VECTOR (31 downto 0);
signal data_2: STD_LOGIC_VECTOR (31 downto 0);
signal data_3: STD_LOGIC_VECTOR (31 downto 0);

--Signals for BCD to Int converter
signal DATA_1_INT: INTEGER range 0 to 99999999;
signal DATA_2_INT: INTEGER range 0 to 99999999;
signal DATA_3_INT: INTEGER range 0 to 99999999;


begin

-- Clock Divdier for DISPLAY
    inst_clk_divider_display: entity work.clock_divider(Behavioral)
    port map (CLK => CLK100MHZ, UPPERBOUND => DISPLAY_UPPERBOUND, SLOWCLK => DISPLAY_CLOCK);

--Display Selector
    inst_display_selector: entity work.display_selector(Behavioral)
    port map (DISPLAY_CLOCK => DISPLAY_CLOCK, CURRENT_DISPLAY => CURRENT_DISPLAY);
    
-- Clock Divider for FSM
    inst_clk_divider_FSM: entity work.clock_divider(Behavioral)
    port map (CLK => CLK100MHZ, UPPERBOUND => FSM_UPPERBOUND, SLOWCLK => FSM_CLOCK);
    
-- Clock Divder for PRNG
    inst_clk_divider_PRNG: entity work.clock_divider(Behavioral)
    port map (CLK => CLK100MHZ, UPPERBOUND => PRNG_UPPERBOUND, SLOWCLK => PRNG_CLOCK);

--FSM
    inst_finite_state_machine: entity work.fsm(Behavioral)
    port map (
    clk => FSM_CLOCK, 
    rst => '0',
    BUFFER_EN => BUFFER_EN,
    BUFFER_RESET => BUFFER_RESET, 
    BTNC => BTNC,
    BTNU => BTNU,
    BTND => BTND,
    BTNL => BTNL,
    BTNR => BTNR,
    COUNT_1 => COUNT_1, 
    COUNT_2 => COUNT_2 ,
    COUNT_3 => COUNT_3 ,
    COUNT_4 => COUNT_4 ,
    COUNT_5 => COUNT_5, 
    COUNT_6 => COUNT_6 ,
    COUNT_7 => COUNT_7 ,
    COUNT_8 => COUNT_8 ,
    counter_en => COUNTER_EN_FSM,
    counter_rst => COUNTER_RST_FSM,
    message => MESSAGE_FSM,
    RECORDED_TIME => RECORDED_TIME,
    RANDOM_INT => RANDOM_INT,
    AVG_TIME => average_BCD,
    BEST_TIME => best_BCD,
    MIN_TIME => min_BCD
    );
    
-- Instantiations of cascaders 
-- TICK signal becomes the INCREMENT signal of the next Cascader
    inst_cascader_1: entity work.cascader(Behavioral)
    port map (EN => COUNTER_EN_FSM, RESET => COUNTER_RST_FSM, INCREMENT => FSM_CLOCK, COUNT => COUNT_1, TICK => TICK_1);
    
    inst_cascader_2: entity work.cascader(Behavioral)
    port map (EN => COUNTER_EN_FSM, RESET => COUNTER_RST_FSM, INCREMENT => TICK_1, COUNT => COUNT_2, TICK => TICK_2);

    inst_cascader_3: entity work.cascader(Behavioral)
    port map (EN => COUNTER_EN_FSM, RESET => COUNTER_RST_FSM, INCREMENT => TICK_2, COUNT => COUNT_3, TICK => TICK_3);

    inst_cascader_4: entity work.cascader(Behavioral)
    port map (EN => COUNTER_EN_FSM, RESET => COUNTER_RST_FSM, INCREMENT => TICK_3, COUNT => COUNT_4, TICK => TICK_4);
    
    inst_cascader_5: entity work.cascader(Behavioral)
    port map (EN => COUNTER_EN_FSM, RESET => COUNTER_RST_FSM, INCREMENT => TICK_4, COUNT => COUNT_5, TICK => TICK_5);
    
    inst_cascader_6: entity work.cascader(Behavioral)
    port map (EN => COUNTER_EN_FSM, RESET => COUNTER_RST_FSM, INCREMENT => TICK_5, COUNT => COUNT_6, TICK => TICK_6);

    inst_cascader_7: entity work.cascader(Behavioral)
    port map (EN => COUNTER_EN_FSM, RESET => COUNTER_RST_FSM, INCREMENT => TICK_6, COUNT => COUNT_7, TICK => TICK_7);

    inst_cascader_8: entity work.cascader(Behavioral)
    port map (EN => COUNTER_EN_FSM, RESET => COUNTER_RST_FSM, INCREMENT => TICK_7, COUNT => COUNT_8, TICK => TICK_8);
 

--Anode Decoder
    inst_anode_decoder: entity work.anode_decoder(Behavioral)
    port map (DISPLAY_SELECTED => CURRENT_DISPLAY, ANODE => AN);
    
-- Multiplexer
    inst_multiplexer: entity work.multiplexer(Behavioral)
    port map (SELECTED_DISPLAY => CURRENT_DISPLAY, MESSAGE => MESSAGE_FSM, BCD => SEGMENT, DP => DP);    

--Seven Segment Display
    inst_bcd_to_7seg: entity work.bcd_to_7seg(Behavioral)
    port map (bcd => SEGMENT, DP => DP, CA => CA, CB => CB, CC => CC, CD => CD, CE => CE, CF => CF, CG => CG);

--Psuedo Random Number Generator (Currently using clk from FSM_CLOCK)
    inst_PRNG: entity work.PRNG(Behavioral)
    port map (clk => PRNG_CLOCK, RANDOM_INT => RANDOM_INT);
    
--Circular Buffer (Data size of 3)
    inst_circular_buffer: entity work.circular_buffer(Behavioral)
    port map (RECORDED_TIME => RECORDED_TIME, BUFFER_EN => BUFFER_EN, BUFFER_RESET => BUFFER_RESET, data_1 => data_1, data_2 => data_2, data_3 => data_3);    

--BCD_to_Integer Converters (Each instantiation corrolates corrolates to a DATA value from the Circular Buffer
    inst_bcd_to_integer_data1: entity work.bcd_to_integer(Behavioral)
    port map (bcd_in => data_1, int_out => DATA_1_INT);
    
    inst_bcd_to_integer_data2: entity work.bcd_to_integer(Behavioral)
    port map (bcd_in => data_2, int_out => DATA_2_INT);
    
    inst_bcd_to_integer_data3: entity work.bcd_to_integer(Behavioral)
    port map (bcd_in => data_3, int_out => DATA_3_INT);

--ALU
    inst_ALU: entity work.ALU(Behavioral)
    port map (clk => PRNG_CLOCK, data_1 => DATA_1_INT, data_2 => DATA_2_INT, data_3 => DATA_3_INT, average => average, best => best, min => min);

--Double Dabblers (Converts binary interger values to BCD values)
    inst_double_dabble_average: entity work.double_dabble(Behavioral) -- Converts Average Time binary int to BCD
    port map (binary_in => average, bcd_out => average_BCD);
    
    inst_double_dabble_best: entity work.double_dabble(Behavioral) --Converts Best Time binary int to BCD
    port map (binary_in => best, bcd_out => best_BCD);
    
    inst_double_dabble_min: entity work.double_dabble(Behavioral) --Converts Slowest (Min) Time binary int to BCD
    port map (binary_in => min, bcd_out => min_BCD);
    
end Behavioral;
