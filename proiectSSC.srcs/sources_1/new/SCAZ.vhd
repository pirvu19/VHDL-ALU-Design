library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity Scazator is
    Port (
        A  : in  STD_LOGIC_VECTOR(3 downto 0);  
        B  : in  STD_LOGIC_VECTOR(3 downto 0);  
        Diff : out STD_LOGIC_VECTOR(3 downto 0);
        Bout : out STD_LOGIC                   
    );
end Scazator;

architecture Behavioral of Scazator is
    signal B_complement : STD_LOGIC_VECTOR(3 downto 0);
    signal temp_Cout : STD_LOGIC;

    component CarrySelectAdder
        Port (
            A  : in  STD_LOGIC_VECTOR(3 downto 0);
            B  : in  STD_LOGIC_VECTOR(3 downto 0);
            Cin : in  STD_LOGIC;
            Sum : out STD_LOGIC_VECTOR(3 downto 0);
            Cout : out STD_LOGIC
        );
    end component;

begin
    B_complement <= (NOT B); 

    SUM_INST : CarrySelectAdder
        port map (
            A    => A,
            B    => B_complement,
            Cin  => '1',       
            Sum  => Diff,
            Cout => temp_Cout
        );

    Bout <= temp_Cout;

end Behavioral;
