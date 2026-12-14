----------------------------------------------------------------------------------
-- Proyecto: SED - Juego Carretera Coche (Nexys A7-100T)
-- Módulo:   input_sync.vhd
-- Descripción:
--   Sincronizador de doble biestable (2-FF) para evitar metaestabilidad en las
--   entradas asíncronas procedentes de pulsadores y switches de la placa.
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity input_sync is
    generic (
        WIDTH      : positive := 1;
        INIT_VALUE : std_logic := '0'
    );
    port (
        clk      : in  std_logic;
        rst      : in  std_logic;
        async_in : in  std_logic_vector(WIDTH - 1 downto 0);
        sync_out : out std_logic_vector(WIDTH - 1 downto 0)
    );
end entity input_sync;

architecture Behavioral of input_sync is
    signal ff1 : std_logic_vector(WIDTH - 1 downto 0) := (others => INIT_VALUE);
    signal ff2 : std_logic_vector(WIDTH - 1 downto 0) := (others => INIT_VALUE);

    -- Atributo de Vivado para colocar ambos biestables próximos y mejorar MTBF
    attribute ASYNC_REG : string;
    attribute ASYNC_REG of ff1 : signal is "TRUE";
    attribute ASYNC_REG of ff2 : signal is "TRUE";
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                ff1 <= (others => INIT_VALUE);
                ff2 <= (others => INIT_VALUE);
            else
                ff1 <= async_in;
                ff2 <= ff1;
            end if;
        end if;
    end process;

    sync_out <= ff2;

end architecture Behavioral;
