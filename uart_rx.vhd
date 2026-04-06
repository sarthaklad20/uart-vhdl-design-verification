----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05.04.2026 12:19:46
-- Design Name: 
-- Module Name: uart_rx - Behavioral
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

entity uart_rx is
    Port (
        clk, tick : in STD_LOGIC;
        rx : in STD_LOGIC;
        data_out : out STD_LOGIC_VECTOR(7 downto 0);
        rx_ready : out STD_LOGIC
    );
end uart_rx;

architecture Behavioral of uart_rx is
    signal shift_reg : STD_LOGIC_VECTOR(9 downto 0) := (others => '1');
    signal count : integer := 0;
    signal receiving : STD_LOGIC := '0';
begin

process(clk)
begin
    if rising_edge(clk) then

        if rx = '0' and receiving = '0' then
            receiving <= '1';
            count <= 0;
            rx_ready <= '0';

        elsif receiving = '1' and tick = '1' then
            shift_reg(count) <= rx;
            count <= count + 1;

            if count = 9 then
                data_out <= shift_reg(8 downto 1);
                rx_ready <= '1';
                receiving <= '0';
            end if;
        end if;
    end if;
end process;

end Behavioral;