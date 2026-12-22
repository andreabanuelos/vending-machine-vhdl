-- Frequency divider: 100 MHz board clock -> 2 Hz.
-- The output toggles every 25 000 000 cycles.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity MAIZ_ZATI is
    Port ( CLK     : in  STD_LOGIC;
           CLK_OUT : out STD_LOGIC);
end MAIZ_ZATI;

architecture Behavioral of MAIZ_ZATI is

constant FINAL: integer := 10#25000000#;
signal KONTA: STD_LOGIC_VECTOR (24 DOWNTO 0);
signal Z: STD_LOGIC;

begin
CLK_OUT <= Z;

KONTAKETA: process (CLK)
begin
   if CLK'EVENT AND CLK = '1' THEN
      KONTA <= KONTA + 1;
      if KONTA = FINAL THEN
         KONTA <= (OTHERS => '0');
         Z <= not Z;
      end if;
   end if;
end process;

end Behavioral;
