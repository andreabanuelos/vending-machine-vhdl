-- Control unit (Moore state machine) of the vending machine.
--   ITXARON : waiting, accumulator cleared (GARBI)
--   SARTU1  : a coin was inserted, add it to the accumulator (KARGA)
--   SARTU2  : wait until the coin button is released (counts each coin once)
--   SALDU   : waiting for more coins or for the sale (SALMENTA)
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity kontrolunitate is
    Port ( CLK            : in  STD_LOGIC;
           RST            : in  STD_LOGIC;
           TXANPONA_SARTU : in  STD_LOGIC;
           SALMENTA       : in  STD_LOGIC;
           GARBI          : out STD_LOGIC;
           KARGA          : out STD_LOGIC);
end kontrolunitate;

architecture Behavioral of kontrolunitate is
type EGOERA is (ITXARON, SARTU1, SARTU2, SALDU);
signal BARNE: EGOERA;

begin
MEMORIA: process (RST, CLK)
begin
   if (RST = '1') then BARNE <= ITXARON;
   elsif (CLK'event AND CLK = '1') then
      case BARNE is
         when ITXARON =>
            if (TXANPONA_SARTU = '1') then BARNE <= SARTU1;
            end if;
         when SARTU1 =>
            if (TXANPONA_SARTU = '0') then BARNE <= SALDU;
            else BARNE <= SARTU2;
            end if;
         when SARTU2 =>
            if (TXANPONA_SARTU = '0') then
               if (SALMENTA = '1') then BARNE <= ITXARON;
               else BARNE <= SALDU;
               end if;
            end if;
         when SALDU =>
            if (SALMENTA = '1') then BARNE <= ITXARON;
            elsif (TXANPONA_SARTU = '1') then BARNE <= SARTU1;
            end if;
      end case;
   end if;
end process;

IRTEERA: process (BARNE)
begin
   case BARNE is
      when ITXARON =>
         KARGA <= '0';
         GARBI <= '1';
      when SARTU1 =>
         KARGA <= '1';
         GARBI <= '0';
      when SARTU2 =>
         KARGA <= '0';
         GARBI <= '0';
      when SALDU =>
         KARGA <= '0';
         GARBI <= '0';
   end case;
end process;

end Behavioral;
