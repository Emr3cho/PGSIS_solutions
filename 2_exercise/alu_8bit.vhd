
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_arith.all;

entity ALU_8bit is
    port (
        A      : in  std_logic_vector(7 downto 0);
        B      : in  std_logic_vector(7 downto 0);
        ALU2   : in  std_logic;
        ALU1   : in  std_logic;
        ALU0   : in  std_logic;
        RESULT : out std_logic_vector(7 downto 0)
    );
end ALU_8bit;

architecture beh of ALU_8bit is
    signal S : std_logic_vector(2 downto 0);
begin
    S <= ALU2 & ALU1 & ALU0;

    process(A, B, S)
    begin
        case S is
            when "000" =>
                RESULT <= A;                 -- Pass through A

            when "001" =>
                RESULT <= A and B;           -- A AND B

            when "010" =>
                RESULT <= A or B;            -- A OR B

            when "011" =>
                RESULT <= not A;             -- NOT A

            when "100" =>
                RESULT <= A + B;             -- A + B

            when "101" =>
                RESULT <= A - B;             -- A - B

            when "110" =>
                RESULT <= A + "00000001";    -- A + 1

            when "111" =>
                RESULT <= A - "00000001";    -- A - 1

            when others =>
                RESULT <= (others => 'X');
        end case;
    end process;
end beh;