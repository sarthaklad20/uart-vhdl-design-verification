----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05.04.2026 12:17:28
-- Design Name: 
-- Module Name: uart_tx - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

entity uart_tx is
    Port (
        clk, tick, start : in STD_LOGIC;
        data : in STD_LOGIC_VECTOR(7 downto 0);
        tx : out STD_LOGIC;
        tx_busy : out STD_LOGIC
    );
end uart_tx;

architecture Behavioral of uart_tx is
    signal shift_reg : STD_LOGIC_VECTOR(9 downto 0);
    signal count : integer := 0;
    signal sending : STD_LOGIC := '0';
begin

process(clk)
variable parity : STD_LOGIC;
begin
    if rising_edge(clk) then

        if start = '1' and sending = '0' then
            parity := data(0) xor data(1) xor data(2) xor data(3) xor
                      data(4) xor data(5) xor data(6) xor data(7);

            shift_reg <= '1' & data & '0'; -- stop + data + start
            sending <= '1';
            count <= 0;

        elsif sending = '1' and tick = '1' then
            tx <= shift_reg(count);
            count <= count + 1;

            if count = 9 then
                sending <= '0';
            end if;
        end if;
    end if;
end process;

tx_busy <= sending;

end Behavioral;