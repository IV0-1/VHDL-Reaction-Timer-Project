----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.03.2025 23:09:14
-- Design Name: 
-- Module Name: reaction_timer_tb - Behavioral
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

entity reaction_timer_tb is
--  Port ( );
end reaction_timer_tb;

architecture Behavioral of reaction_timer_tb is
signal CLK100MHZ : STD_LOGIC := '0';
signal BTNC : STD_LOGIC := '0';
signal BTNL : STD_LOGIC := '0';
signal BTNR : STD_LOGIC := '0';
signal BTNU : STD_LOGIC := '0';
signal BTND : STD_LOGIC := '0';
signal AN : STD_LOGIC_VECTOR (7 downto 0);

signal CA: STD_LOGIC := '0';
signal CB: STD_LOGIC := '0';
signal CC: STD_LOGIC := '0';
signal CD: STD_LOGIC := '0';
signal CE: STD_LOGIC := '0';
signal CF: STD_LOGIC := '0';
signal CG: STD_LOGIC := '0';

begin

inst_reaction_timer : entity work.reaction_timer(Behavioral)
port map(
            CLK100MHZ => CLK100MHZ, 
            AN => AN, 
            CA => CA,
            CB => CB,
            CC => CC,
            CD => CD,
            CE => CE,
            CF => CF,
            CG => CG,
            BTNC => BTNC);

clock: process
    begin
        wait for 10ns;
        CLK100MHZ <= NOT CLK100MHZ;
        wait for 10ns;
        CLK100MHZ <= NOT CLK100MHZ;
    end process;

button_press: process
    begin
        wait for 100ms;
        BTNC <= NOT BTNC;
        wait for 5ms;
        BTNC <= NOT BTNC;
        wait for 100ms;
        BTNC <= NOT BTNC;
        wait for 5ms;
        BTNC <= NOT BTNC;
        wait for 100ms;
    end process;

end Behavioral;
