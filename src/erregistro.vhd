-- 5-bit register with load (KARGA) and asynchronous clear (GARBI).
-- Used by the accumulator to store the money inserted so far.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity erregistro is
    Port ( CLK     : in  STD_LOGIC;
           KARGA   : in  STD_LOGIC;
           GARBI   : in  STD_LOGIC;
           SARRERA : in  STD_LOGIC_VECTOR (4 downto 0);
           IRTEERA : out STD_LOGIC_VECTOR (4 downto 0));
end erregistro;

architecture Behavioral of erregistro is
signal DATU: STD_LOGIC_VECTOR (4 downto 0);

begin
IRTEERA <= DATU;

MEMORIA: process (GARBI, CLK)
begin
if GARBI = '1' then
   DATU <= (OTHERS => '0');
elsif (CLK'EVENT AND CLK = '1') then
   if KARGA = '1' then
      DATU <= SARRERA;
   end if;
end if;
end process;

end Behavioral;
