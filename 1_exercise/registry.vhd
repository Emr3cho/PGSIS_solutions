library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity REG is
    generic (n : natural := 2);
    port (
        I    : in  std_logic_vector (n-1 downto 0);
        CLK  : in  std_logic;
        LOAD : in  std_logic;
        RST  : in  std_logic;
        Q    : out std_logic_vector (n-1 downto 0)
    );
end REG;

architecture beh of REG is

    signal Q_tmp : std_logic_vector (n-1 downto 0);

begin

    process (I, CLK, LOAD, RST)
    begin

        if RST = '0' then
            Q_tmp <= (Q_tmp'range => '0');

        elsif (CLK = '1' and CLK'event) then
            if LOAD = '1' then
                Q_tmp <= I;
            end if;
        end if;

    end process;

    Q <= Q_tmp;

end beh;