----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05.04.2026 12:22:15
-- Design Name: 
-- Module Name: uart_top - Behavioral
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

entity uart_top is
    Port (
        clk : in STD_LOGIC;
        start : in STD_LOGIC;
        data_in : in STD_LOGIC_VECTOR(7 downto 0);
        data_out : out STD_LOGIC_VECTOR(7 downto 0)
    );
end uart_top;

architecture Behavioral of uart_top is

signal tx, tick : STD_LOGIC;
signal rx_ready, tx_busy : STD_LOGIC;

begin

baud: entity work.baud_gen port map(clk, tick);

tx_mod: entity work.uart_tx
port map(clk, tick, start, data_in, tx, tx_busy);

-- Loopback
rx_mod: entity work.uart_rx
port map(clk, tick, tx, data_out, rx_ready);

end Behavioral;