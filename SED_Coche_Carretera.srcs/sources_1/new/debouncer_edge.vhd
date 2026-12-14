----------------------------------------------------------------------------------
-- Proyecto: SED - Juego Carretera Coche (Nexys A7-100T)
-- Módulo:   debouncer_edge.vhd
-- Descripción:
--   Filtro antirrebotes síncrono basado en tick de 1 kHz + detector de flanco
--   de subida (pulso de 1 ciclo de reloj) y salida estable filtrada.
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity debouncer_edge is
    generic (
        DEBOUNCE_TICKS : positive := 20  -- 20 ticks @ 1 kHz = 20 ms
    );
    port (
        clk        : in  std_logic;
        rst        : in  std_logic;
        tick_1khz  : in  std_logic;
        btn_sync   : in  std_logic;
        btn_stable : out std_logic;
        btn_rise   : out std_logic
    );
end entity debouncer_edge;

architecture Behavioral of debouncer_edge is
    signal cnt       : integer range 0 to DEBOUNCE_TICKS := 0;
    signal stable_q  : std_logic := '0';
    signal stable_d1 : std_logic := '0';
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if rst = '1' then
                cnt       <= 0;
                stable_q  <= '0';
                stable_d1 <= '0';
            else
                stable_d1 <= stable_q;

                if btn_sync = stable_q then
                    cnt <= 0;
                elsif tick_1khz = '1' then
                    if cnt >= DEBOUNCE_TICKS - 1 then
                        stable_q <= btn_sync;
                        cnt      <= 0;
                    else
                        cnt <= cnt + 1;
                    end if;
                end if;
            end if;
        end if;
    end process;

    btn_stable <= stable_q;
    btn_rise   <= '1' when (stable_q = '1' and stable_d1 = '0') else '0';

end architecture Behavioral;
