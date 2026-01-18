library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Impartitor is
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
end Impartitor;

architecture Behavioral of Impartitor is
  type state_type is (IDLE, INIT, SHIFT_SUB, CHECK_SIGN, COUNT, FINAL);
  signal state : state_type := IDLE;

  signal A       : signed(4 downto 0) := (others => '0');  
  signal Q       : std_logic_vector(3 downto 0) := (others => '0'); 
  signal M       : signed(4 downto 0) := (others => '0');  
  signal counter : integer range 0 to 4 := 0;              
  signal N       : integer := 4;                           
  signal Q0      : std_logic := '0';                       
begin

  process(clk, reset)
  begin
    if reset = '1' then
      -- Reset sincron
      state <= IDLE;
      A     <= (others => '0');
      Q     <= (others => '0');
      M     <= (others => '0');
      counter <= 0;
      done  <= '0';

    elsif rising_edge(clk) then
      case state is

        when IDLE =>
          if start = '1' then
            
            M <= resize(signed(divisor), 5); 
            Q <= dividend;                  
            A <= (others => '0');        
            counter <= N;                     
            state <= SHIFT_SUB;
          end if;

        when SHIFT_SUB =>
         
          A <= shift_left(A, 1);
          A(0) <= Q(3);
          Q <= Q(2 downto 0) & '0';

          
          A <= A - M;
          state <= CHECK_SIGN;

        when CHECK_SIGN =>
          if A(4) = '1' then
            A <= A + M;
            Q(0) <= '0';
          else
            Q(0) <= '1';
          end if;
          state <= COUNT;

        when COUNT =>
          counter <= counter - 1;
          if counter = 0 then
            state <= FINAL;
          else
            state <= SHIFT_SUB;
          end if;

        when FINAL =>
          done <= '1';
          quotient <= Q;
          remainder <= std_logic_vector(A(3 downto 0)); 
          state <= IDLE;

        when others =>
          state <= IDLE;

      end case;
    end if;
  end process;
  
end Behavioral;