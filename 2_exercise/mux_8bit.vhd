
library ieee;
use ieee.std_logic_1164.all;

entity MUX2x1_8bit is
    port(
        D1 : in  std_logic_vector(7 downto 0);
        D0 : in  std_logic_vector(7 downto 0);
        S  : in  std_logic;
        Q  : out std_logic_vector(7 downto 0)
    );
end MUX2x1_8bit;

architecture beh of MUX2x1_8bit is
begin
    process(D1, D0, S)
    begin
        if S = '0' then
            Q <= D0;
        else
            Q <= D1;
        end if;
    end process;
end beh;