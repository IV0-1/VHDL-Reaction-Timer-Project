## Reaction Timer Project - Thursday Group 12

### About Project

This is a reaction timer project, designed to run on a Nexys-4 DDR FPGA board. The program starts with a countdown sequence,shown on the display as a set of decimal points that turn off sequentially,but at random intervals. After the last decimal point turns off, the user's reaction time starts counting up in milliseconds.
* Pressing BTNC stores the user's reaction time.
    * If BTNC is pressed before the countdown sequence ends, an error message is displayed.
    * Pressing BTNC again resets the program.
* When idle:
    * BNTR shows average user reaction time
    * BNTU shows slowest reaction time
    * BNTD shows shortest reaction time.
    * BTNL clears stored reaction time data.

---

### How to Run This Project

Using Vivado 2022.2, perform the following steps to load the program onto your FPGA board:

---

1. Open Vivado 2022.2 on your PC or Mac, and connect the FPGA board.
2. Under 'Quick Start', click Open Project.
3. In the project's root folder, navigate to 'reaction_timer.xpr' and click OK.
4. In the left Project Manager tab, click on 'Run Synthesis'. This should take a few minutes.
5. When synthesis is complete, click OK to run implementation. After this, select 'Generate Bitstream'.
6. Under 'Program and Debug' click Open Target > Auto Connect.
7. Select your FPGA board and click 'Program Device'.

If the board is not detected, try using a different USB cable or reinstalling board drivers.