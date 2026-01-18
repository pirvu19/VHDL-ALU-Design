library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity Inmultitor is
  Port (
    clk       : in  std_logic;                       
    reset     : in  std_logic;                       
    start     : in  std_logic;                       
    a         : in  std_logic_vector(3 downto 0);    
    b         : in  std_logic_vector(3 downto 0);    
    result    : out std_logic_vector(7 downto 0);    
    done      : out std_logic                        
  );
end Inmultitor;

architecture Behavioral of Inmultitor is

  type state_type is (IDLE, CALCULATE, FINISH);
  signal state   : state_type := IDLE;

  signal temp_result : unsigned(7 downto 0) := (others => '0'); 
  signal T           : std_logic := '0';                        
  signal counter     : integer range 0 to 4 := 0;               

begin

  process(clk, reset)
  begin
    if reset = '1' then
      state <= IDLE;
      temp_result <= (others => '0');
      T <= '0';
      counter <= 0;
      result <= (others => '0');
      done <= '0';

    elsif rising_edge(clk) then
      case state is

        when IDLE =>
          if start = '1' then
            temp_result <= (others => '0');
            T <= '0';
            counter <= 0;
            done <= '0';
            state <= CALCULATE;
          end if;

        when CALCULATE =>
          if counter < 4 then
            if a(counter) = '1' then
              temp_result <= temp_result + (unsigned(b) sll counter);
            end if;
            counter <= counter + 1;
          else
            state <= FINISH;
          end if;

        when FINISH =>
          result <= std_logic_vector(temp_result);
          done <= '1';
          state <= IDLE;

      end case;
    end if;
  end process;

end Behavioral;





    
    
    
    
    
    
    
    
    
    
    
    
    
    
    