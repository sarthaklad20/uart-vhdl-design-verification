----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 05.04.2026 12:14:51
-- Design Name: 
-- Module Name: baud_gen - Behavioral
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

entity baud_gen is
    Port ( clk : in STD_LOGIC;
           tick : out STD_LOGIC );
end baud_gen;

architecture Behavioral of baud_gen is
    signal count : integer := 0;
begin

process(clk)
begin
    if rising_edge(clk) then
        if count = 4 then   -- small for simulation
            count <= 0;
            tick <= '1';
        else
            count <= count + 1;
            tick <= '0';
        end if;
    end if;
end process;

end Behavioral;