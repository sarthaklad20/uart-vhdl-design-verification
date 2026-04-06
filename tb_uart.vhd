----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05.04.2026 12:27:02
-- Design Name: 
-- Module Name: tb_uart - Behavioral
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

entity tb_uart is
end tb_uart;

architecture Behavioral of tb_uart is

signal clk : STD_LOGIC := '0';
signal start : STD_LOGIC := '0';
signal data_in : STD_LOGIC_VECTOR(7 downto 0);
signal data_out : STD_LOGIC_VECTOR(7 downto 0);

begin

uut: entity work.uart_top
port map(clk, start, data_in, data_out);

-- Clock (10 ns period)
process
begin
    clk <= '0';
    wait for 5 ns;
    clk <= '1';
    wait for 5 ns;
end process;

-- Stimulus
process
begin

    data_in <= "10101010";
    wait for 20 ns;
    start <= '1';
    wait for 20 ns;
    start <= '0';

    wait for 2000 ns;

    data_in <= "11001100";
    wait for 20 ns;
    start <= '1';
    wait for 20 ns;
    start <= '0';

    wait;

end process;

end Behavioral;