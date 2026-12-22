-- 5-bit comparator: A > B, A = B, A < B.
-- Used to compare the accumulated money with the product price.
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity KONPARADOREA is
    Port ( A      : in  STD_LOGIC_VECTOR (4 downto 0);
           B      : in  STD_LOGIC_VECTOR (4 downto 0);
           A_HAND_B : out STD_LOGIC;
           A_BERD_B : out STD_LOGIC;
           A_TXIK_B : out STD_LOGIC);
end KONPARADOREA;

architecture Behavioral of KONPARADOREA is

begin
A_HAND_B <= '1' when A > B else '0';
A_BERD_B <= '1' when A = B else '0';
A_TXIK_B <= '1' when A < B else '0';

end Behavioral;
