library ieee;
use ieee.std_logic_1164.all;

entity twocomp is
  port (
    in1, in2, in3 : in std_logic;
    out1          : out std_logic
  );
end twocomp;

architecture structure of twocomp is

  component nand1
    port(
      in11, in22 : in std_logic;
      out0       : out std_logic
    );
  end component;

  component xor2
    port(
      in33, in44 : in std_logic;
      out2       : out std_logic
    );
  end component;

  signal out3 : std_logic;

begin

  a1: nand1 port map(in11 => in1, in22 => in2, out0 => out3);
  a2: xor2  port map(in33 => out3, in44 => in3, out2 => out1);

end structure;


library ieee;
use ieee.std_logic_1164.all;

entity nand1 is
  port(
    in11, in22 : in std_logic;
    out0       : out std_logic
  );
end nand1;

architecture dataflow1 of nand1 is
begin
  out0 <= in11 nand in22;
end dataflow1;


library ieee;
use ieee.std_logic_1164.all;

entity xor2 is
  port(
    in33, in44 : in std_logic;
    out2       : out std_logic
  );
end xor2;

architecture dataflow2 of xor2 is
begin
  out2 <= in33 xor in44;
end dataflow2;