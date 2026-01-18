library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ALU_hw is
    Port (
        SW_A : in STD_LOGIC_VECTOR (7 downto 0);
        SW_B : in STD_LOGIC_VECTOR (7 downto 0);
        SW_Op : in STD_LOGIC_VECTOR (2 downto 0);
        LED_Result : out STD_LOGIC_VECTOR (7 downto 0)
    );
end ALU_hw;

architecture Behavioral of ALU_hw is
    signal A, B : STD_LOGIC_VECTOR(7 downto 0);
    signal Op : STD_LOGIC_VECTOR(2 downto 0);
    signal Result : STD_LOGIC_VECTOR(7 downto 0);
begin
    A <= SW_A;
    B <= SW_B;
    Op <= SW_Op;

    uut: entity work.ALU
        port map (
            A => A,
            B => B,
            Op => Op,
            Result => Result
        );

    LED_Result <= Result;
end Behavioral;
