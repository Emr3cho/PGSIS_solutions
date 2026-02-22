library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.std_logic_arith.all;

entity ALU is
port ( 
    A: in std_logic_vector (1 downto 0);
    B: in std_logic_vector (1 downto 0);
    S: in std_logic_vector (1 downto 0);
    RESULT: out std_logic_vector (1 downto 0)
);
end ALU; 
architecture beh of ALU is
begin

process (A,B,S)
begin

    case S is 
        when "00" => RESULT <= A + B;
        when "01" => RESULT <= A+(not B)+1;
        when "10" => RESULT <= A and B;
        when "11" => RESULT <= A or B;
        when others => RESULT <= "XX";
    end case; end process;
end beh;