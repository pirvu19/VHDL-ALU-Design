library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity CarrySelectAdder is
    Port (
        Cin  : in  STD_LOGIC; 
        A    : in  STD_LOGIC_VECTOR(3 downto 0);  
        B    : in  STD_LOGIC_VECTOR(3 downto 0);                    
        Sum  : out STD_LOGIC_VECTOR(3 downto 0); 
        Cout : out STD_LOGIC                    
    );
end CarrySelectAdder;

architecture Behavioral of CarrySelectAdder is
    signal S0, S1 : STD_LOGIC_VECTOR(3 downto 0); 
    signal C0, C1 : STD_LOGIC;                    
    signal C2 : STD_LOGIC;                        
begin

    process (A, B, Cin)
        variable temp_sum_0 : STD_LOGIC_VECTOR(2 downto 0); 
    begin
        temp_sum_0 := ('0' & A(1 downto 0)) + ('0' & B(1 downto 0)) + Cin; 
        S0(1 downto 0) <= temp_sum_0(1 downto 0);
        C2 <= temp_sum_0(2); 
    end process;

    process (A, B, C2)
        variable sum_with_carry0, sum_with_carry1 : STD_LOGIC_VECTOR(2 downto 0);
    begin
        -- Cazul Carry = 0
        sum_with_carry0 := ('0' & A(3 downto 2)) + ('0' & B(3 downto 2));
        -- Cazul Carry = 1
        sum_with_carry1 := ('0' & A(3 downto 2)) + ('0' & B(3 downto 2)) + "001";

        if C2 = '0' then
            S0(3 downto 2) <= sum_with_carry0(1 downto 0);
            C0 <= sum_with_carry0(2); 
        else
            S0(3 downto 2) <= sum_with_carry1(1 downto 0);
            C0 <= sum_with_carry1(2); 
        end if;
    end process;

    Sum <= S0;
    Cout <= C0;

end Behavioral;
