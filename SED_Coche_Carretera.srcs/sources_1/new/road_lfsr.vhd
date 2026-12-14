----------------------------------------------------------------------------------
-- Proyecto: SED - Juego Carretera Coche (Nexys A7-100T)
-- Módulo:   road_lfsr.vhd
-- Descripción:
--   Generador pseudoaleatorio LFSR de 16 bits (polinomio x^16+x^14+x^13+x^11+1)
--   para generar las curvas izquierda/derecha/recta de la carretera.
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity road_lfsr is
    generic (
        SEED : std_logic_vector(15 downto 0) := x"ACE1"
    );
    port (
        clk      : in  std_logic;
        rst      : in  std_logic;
        enable   : in  std_logic;
        rand_out : out std_logic_vector(15 downto 0)
    );
end entity road_lfsr;

architecture Behavioral of road_lfsr is
    signal lfsr_reg : std_logic_vector(15 downto 0) := SEED;
begin

    process(clk)
        variable fb : std_logic;
    begin
        if rising_edge(clk) then
            if rst = '1' then
                lfsr_reg <= SEED;
            elsif enable = '1' then
                -- Realimentación XOR para secuencia máxima (65535 estados)
                fb := lfsr_reg(15) xor lfsr_reg(13) xor lfsr_reg(12) xor lfsr_reg(10);
                lfsr_reg <= lfsr_reg(14 downto 0) & fb;
            end if;
        end if;
    end process;

    rand_out <= lfsr_reg;

end architecture Behavioral;
