
library ieee;
use ieee.std_logic_1164.all;

entity REG_8bit is
    port (
        I     : in  std_logic_vector(7 downto 0);
        CLK   : in  std_logic;
        LOAD  : in  std_logic;
        CLEAR : in  std_logic;
        Q     : out std_logic_vector(7 downto 0)
    );
end REG_8bit;

architecture beh of REG_8bit is
    signal Q_tmp : std_logic_vector(7 downto 0);
begin
    process(CLK, CLEAR)
    begin
        if CLEAR = '1' then
            Q_tmp <= (others => '0');
        elsif rising_edge(CLK) then
            if LOAD = '1' then
                Q_tmp <= I;
            end if;
        end if;
    end process;

    Q <= Q_tmp;
end beh;