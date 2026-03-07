
library ieee;
use ieee.std_logic_1164.all;

entity TRISTATE_8bit is
    port (
        A  : in  std_logic_vector(7 downto 0);
        OE : in  std_logic;
        Y  : out std_logic_vector(7 downto 0)
    );
end TRISTATE_8bit;

architecture beh of TRISTATE_8bit is
begin
    process(A, OE)
    begin
        if OE = '1' then
            Y <= A;
        else
            Y <= (others => 'Z');
        end if;
    end process;
end beh;