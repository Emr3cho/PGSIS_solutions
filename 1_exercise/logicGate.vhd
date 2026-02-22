library ieee;
use ieee.std_logic_1164.all;

entity NOR1 is
port(   X0 : in std_logic;
	X1 : in std_logic;
	Y: out std_logic);
end NOR1;

architecture beh of NOR1 is
begin

process (X0, X1)
begin
if (X0 = '0' and X1 = '0') then
Y <= '1';
else
Y <= '0';
end if;
end process;
end beh;

library ieee;
use ieee.std_logic_1164.all;
 
entity NOR2 is
    port (
        X0 : in std_logic;
        X1 : in std_logic;
        Y  : out std_logic
    );
end NOR2;