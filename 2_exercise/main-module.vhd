
library ieee;
use ieee.std_logic_1164.all;

entity DATAPATH is
    port (
        Data_Input  : in  std_logic_vector(7 downto 0);
        IE          : in  std_logic;
        ALU2        : in  std_logic;
        ALU1        : in  std_logic;
        ALU0        : in  std_logic;
        Load        : in  std_logic;
        Clear       : in  std_logic;
        Clock       : in  std_logic;
        OE          : in  std_logic;
        Data_Output : out std_logic_vector(7 downto 0)
    );
end DATAPATH;

architecture structural of DATAPATH is

    component MUX2x1_8bit
        port(
            D1 : in  std_logic_vector(7 downto 0);
            D0 : in  std_logic_vector(7 downto 0);
            S  : in  std_logic;
            Q  : out std_logic_vector(7 downto 0)
        );
    end component;

    component ALU_8bit
        port (
            A      : in  std_logic_vector(7 downto 0);
            B      : in  std_logic_vector(7 downto 0);
            ALU2   : in  std_logic;
            ALU1   : in  std_logic;
            ALU0   : in  std_logic;
            RESULT : out std_logic_vector(7 downto 0)
        );
    end component;

    component REG_8bit
        port (
            I     : in  std_logic_vector(7 downto 0);
            CLK   : in  std_logic;
            LOAD  : in  std_logic;
            CLEAR : in  std_logic;
            Q     : out std_logic_vector(7 downto 0)
        );
    end component;

    component TRISTATE_8bit
        port (
            A  : in  std_logic_vector(7 downto 0);
            OE : in  std_logic;
            Y  : out std_logic_vector(7 downto 0)
        );
    end component;

    signal mux_out      : std_logic_vector(7 downto 0);
    signal alu_out      : std_logic_vector(7 downto 0);
    signal reg_out      : std_logic_vector(7 downto 0);
    signal const_one    : std_logic_vector(7 downto 0);

begin

    const_one <= "00000001";

    U1: MUX2x1_8bit
        port map(
            D1 => Data_Input,
            D0 => const_one,
            S  => IE,
            Q  => mux_out
        );

    U2: ALU_8bit
        port map(
            A      => mux_out,
            B      => reg_out,
            ALU2   => ALU2,
            ALU1   => ALU1,
            ALU0   => ALU0,
            RESULT => alu_out
        );

    U3: REG_8bit
        port map(
            I     => alu_out,
            CLK   => Clock,
            LOAD  => Load,
            CLEAR => Clear,
            Q     => reg_out
        );

    U4: TRISTATE_8bit
        port map(
            A  => reg_out,
            OE => OE,
            Y  => Data_Output
        );

end structural;