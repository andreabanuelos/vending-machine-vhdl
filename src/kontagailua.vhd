-- 6-bit down counter used by the timer.
-- KARGA_MUGA loads the start value (MUGA); KONTA_BUKAERA = '1' when it reaches 0.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity KONTAGAILUA is
    Port ( CLK           : in  STD_LOGIC;
           KARGA_MUGA    : in  STD_LOGIC;
           MUGA          : in  STD_LOGIC_VECTOR (5 downto 0);
           KONTA_BUKAERA : out STD_LOGIC;
           KONTAKETA     : out STD_LOGIC_VECTOR (5 downto 0));
end KONTAGAILUA;

architecture Behavioral of KONTAGAILUA is
signal DENBORA: STD_LOGIC_VECTOR (5 downto 0) := (others => '0');

begin
KONTA_BUKAERA <= '1' when DENBORA = 0 else '0';
KONTAKETA <= DENBORA;

KONTAGAILUA: process (CLK)
begin
   if rising_edge(CLK) then
      if KARGA_MUGA = '1' then
         DENBORA <= MUGA;
      elsif DENBORA /= 0 then
         DENBORA <= DENBORA - 1;
      end if;
   end if;
end process;

end Behavioral;
