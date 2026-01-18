LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.ALL;

ENTITY ALU_tb IS
END ALU_tb;

ARCHITECTURE behavior OF ALU_tb IS
    -- semnale interne pentru testbench
    SIGNAL clk_tb : STD_LOGIC := '0';
    SIGNAL Accumulator_tb : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    SIGNAL B_tb : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    SIGNAL ALUCtrl_tb : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    SIGNAL sa_tb : STD_LOGIC_VECTOR(3 downto 0) := "0000";
    SIGNAL Result_tb : STD_LOGIC_VECTOR(7 downto 0);

BEGIN
    -- Instanțiere ALU
    uut: ENTITY work.ALU
        PORT MAP (
            clk => clk_tb,
            Accumulator => Accumulator_tb,
            B => B_tb,
            ALUCtrl => ALUCtrl_tb,
            sa => sa_tb,
            Result => Result_tb
        );

    -- Generare semnal de ceas
    clk_process : PROCESS
    BEGIN
        clk_tb <= NOT clk_tb;
        WAIT FOR 10 ns;
    END PROCESS;

    -- Stimuli pentru test
    stim_proc: PROCESS
    BEGIN
        -- Inițializare
        WAIT FOR 10 ns;
        ALUCtrl_tb <= "0000"; -- Adunare
        B_tb <= "0011"; -- 3
        Accumulator_tb <= "0100"; -- 4
        WAIT FOR 20 ns;

        ALUCtrl_tb <= "0001"; -- Scădere
        B_tb <= "0001"; -- 1
        WAIT FOR 20 ns;

        -- Adaugă alte teste
        WAIT;
    END PROCESS;
END behavior;
