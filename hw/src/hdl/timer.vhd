---------------------------------------------------------------------------------------------------------------------------
-- File Name       : timer.vhd
-- Description     : Free-running timer that generates a one-clock tick every 10,001 clock cycles (about 0.2 ms at 50 MHz) and a pulse output that toggles on each tick. The tick is used to pace periodic operations such as UART transfers.
-- © [2026] Microchip Technology Inc. and its subsidiaries
-- Subject to your compliance with the terms and conditions of the license agreement accompanying
-- this software, you may use this Microchip software and any derivatives exclusively with Microchip products.
-- You are responsible for complying with third party license terms applicable to your use of
-- third party software (including open source software) that may accompany this Microchip software.
-- SOFTWARE IS “AS IS.” NO WARRANTIES, WHETHER EXPRESS, IMPLIED OR STATUTORY, APPLY TO THIS SOFTWARE,
-- INCLUDING ANY IMPLIED WARRANTIES OF NON-INFRINGEMENT, MERCHANTABILITY, OR FITNESS FOR A PARTICULAR PURPOSE.
-- IN NO EVENT WILL MICROCHIP BE LIABLE FOR ANY INDIRECT, SPECIAL, PUNITIVE, INCIDENTAL OR CONSEQUENTIAL LOSS, DAMAGE,
-- COST OR EXPENSE OF ANY KIND WHATSOEVER RELATED TO THE SOFTWARE, HOWEVER CAUSED, EVEN IF MICROCHIP HAS BEEN ADVISED
-- OF THE POSSIBILITY OR THE DAMAGES ARE FORESEEABLE. TO THE FULLEST EXTENT ALLOWED BY LAW, MICROCHIP’S TOTAL LIABILITY
-- ON ALL CLAIMS RELATED TO THE SOFTWARE WILL NOT EXCEED AMOUNT OF FEES, IF ANY, YOU PAID DIRECTLY TO MICROCHIP FOR THIS
-- SOFTWARE.
--***************************************************************************************************************************

--=================================================================================================
-- Libraries
--=================================================================================================
LIBRARY IEEE;
USE IEEE.STD_LOGIC_UNSIGNED.ALL;
USE IEEE.std_logic_1164.ALL;

ENTITY timer IS
PORT (
    -- Reset signal
	reset_i 	    : IN STD_LOGIC;
    -- System reset
    sys_clk_i 	    : IN STD_LOGIC;
    -- Output pulse
    tick_o          : OUT STD_LOGIC;
    pulse_o         : OUT STD_LOGIC
);
END timer;

--=================================================================================================
-- Architecture body
--=================================================================================================
ARCHITECTURE t1 OF timer IS
--=================================================================================================
-- Component declarations
--=================================================================================================
--NA--

--=================================================================================================
-- Synthesis Attributes
--=================================================================================================
--NA--

--=================================================================================================
-- Signal declarations
--=================================================================================================
SIGNAL s_out : STD_LOGIC_VECTOR(15 DOWNTO 0);
SIGNAL s_pulse : STD_LOGIC;


BEGIN
--=================================================================================================
-- Top level output port assignments
--=================================================================================================
pulse_o <= s_pulse;
--=================================================================================================
-- Synchronous blocks
--=================================================================================================
DELAY_PROC:
    PROCESS(reset_i,sys_clk_i)
    BEGIN
        IF (reset_i = '0') THEN
            s_out <= (OTHERS => '0');
            tick_o  <= '0';
            s_pulse <= '0';
        ELSIF rising_edge(sys_clk_i) THEN
            IF(s_out(15 DOWNTO 0) = x"2710")THEN--50MHz clock, x"4C0000" counts = 99.61ms//2FA//C350 -> 1ms//2710 -> 0.2ms
                s_out <= (OTHERS => '0');
                tick_o <= '1';
                s_pulse <= NOT(s_pulse);
            ELSE
                tick_o <= '0';
                s_out  <= s_out + '1';
            END IF;
        END IF;
    END PROCESS;


--=================================================================================================
-- Component Instantiations
--=================================================================================================
--NA--
end t1;
