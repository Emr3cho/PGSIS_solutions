library ieee;
use ieee.std_logic_1164.all;
entity MUX is
port( 
D3: in std_logic;
D2: in std_logic;
D1: in std_logic;
D0: in std_logic;
S: in std_logic_vector (1 downto 0);
Q: out std_logic
);

end MUX;
architecture beh of MUX is
begin
process (D3, D2, D1, D0,S)
begin

case S is
when "00" => Q <= D0;
when "01" => Q <= D1;
when "10" => Q <= D2;
when "11" => Q <= D3;
when others => Q <= 'Z';
end case;
end process;
end beh;