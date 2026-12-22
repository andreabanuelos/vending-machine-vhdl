-- Coin decoder: converts the coin selector into its value in cents.
-- "001" = 5c, "010" = 10c, "100" = 20c.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity TXANPON_BALIO is
    Port ( TXANPONA : in  STD_LOGIC_VECTOR (2 downto 0);
           DIRU_OUT : out STD_LOGIC_VECTOR (4 downto 0));
end TXANPON_BALIO;

architecture Behavioral of TXANPON_BALIO is

begin
with TXANPONA select
   DIRU_OUT <= "10100" when "100",
               "01010" when "010",
               "00101" when "001",
               "00000" when others;

end Behavioral;
