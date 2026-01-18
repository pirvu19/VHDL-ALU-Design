library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity ALU is
    Port (
        clk: in STD_LOGIC;
        Reset: in STD_LOGIC;
        Start: in STD_LOGIC;
        Accumulator : inout STD_LOGIC_VECTOR(3 downto 0);
        B : in STD_LOGIC_VECTOR(3 downto 0);
        ALUCtrl : in STD_LOGIC_VECTOR(3 downto 0);
        sa : in STD_LOGIC_VECTOR(3 downto 0);
        Result : out STD_LOGIC_VECTOR(7 downto 0)
        );
end ALU;

architecture Behavioral of ALU is
    signal Temp : STD_LOGIC_VECTOR(7 downto 0);
    signal ResInmultire : STD_LOGIC_VECTOR(7 downto 0);
    signal Cat : STD_LOGIC_VECTOR(3 downto 0);
    signal Rest : STD_LOGIC_VECTOR(3 downto 0);
    signal A_aux : STD_LOGIC_VECTOR(3 downto 0);
    signal B_aux : STD_LOGIC_VECTOR(3 downto 0);
    signal Done: STD_LOGIC;
    
component Inmultitor is
  Port (
    clk       : in  std_logic;                       
    reset     : in  std_logic;                       
    start     : in  std_logic;                       
    a         : in  std_logic_vector(3 downto 0);    
    b         : in  std_logic_vector(3 downto 0);    
    result    : out std_logic_vector(7 downto 0);    
    done      : out std_logic                        
  );
end component;
    
component Impartitor is
  Port (
    clk     : in  std_logic;                     
    reset   : in  std_logic;                     
    start   : in  std_logic;                     
    dividend: in  std_logic_vector(3 downto 0);  
    divisor : in  std_logic_vector(3 downto 0); 
    quotient: out std_logic_vector(3 downto 0);  
    remainder: out std_logic_vector(3 downto 0); 
    done    : out std_logic                      
  );
end component;
    
begin
    A_aux<=Accumulator;
    B_aux<=B;
      MUL_inst: Inmultitor
    port map(
      clk => clk, 
      reset => Reset, 
      start => Start, 
      a => A_aux, 
      b => B_aux, 
      result => ResInmultire, 
      done => Done
    );
    
    
  DIV_inst: Impartitor
    port map(
      clk => clk, 
      reset => Reset, 
      start => Start, 
      dividend => A_aux, 
      divisor => B_aux, 
      quotient => Cat, 
      remainder => Rest, 
      done => Done
    );

    process(clk, ALUCtrl, Accumulator, B, sa)
    begin
        if rising_edge(clk) then
            case ALUCtrl is
                --adunare
                when "0000" => 
                    Temp <= "0000" & (Accumulator + B);
                    
                 --scadere
                when "0001" =>
                    Temp <= "0000" & (Accumulator - B);
                    
                --incrementare
                when "0010" =>
                    Temp <= "0000" & (Accumulator + 1);

                --decrementare
                when "0011" =>
                    Temp <= "0000" & (Accumulator - 1);

                --and
                when "0100" =>
                    Temp <= "0000" & (Accumulator and B);

                --or
                when "0101" =>
                    Temp <= "0000" & (Accumulator or B);

                --not
                when "0110" =>
                    Temp <= "0000" & (not Accumulator);

                --negare
                when "0111" =>
                    Temp <= "0000" & (not Accumulator + 1);

                --sll
                when "1000" =>
                    Temp <= "0000" & to_stdlogicvector(to_bitvector(B) sll conv_integer(sa));

                --srl
                when "1001" =>
                    Temp <= "0000" & to_stdlogicvector(to_bitvector(B) srl conv_integer(sa));

                --inmultire
                when "1010" =>
                    Temp <= ResInmultire;

                --impartire
                when "1011" => 
                    Temp <= "0000" & Cat;
                    
                when others =>
                    Temp <= (others => 'X');
            end case; 

            
            Result <= Temp;
        end if;
    end process;
end Behavioral;