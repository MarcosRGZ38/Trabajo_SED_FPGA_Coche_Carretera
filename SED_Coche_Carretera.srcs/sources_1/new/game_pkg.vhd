----------------------------------------------------------------------------------
-- Proyecto: SED - Juego Carretera Coche (Nexys A7-100T)
-- Módulo:   game_pkg.vhd
-- Descripción:
--   Paquete común con tipos, constantes de configuración del juego y funciones
--   de codificación para los displays de 7 segmentos (ánodo común, activo en bajo).
----------------------------------------------------------------------------------

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

package game_pkg is

    -- Estados de la máquina de estados principal
    type game_state_t is (
        S_IDLE,       -- Esperando inicio; permite elegir dificultad y tipo de coche
        S_PLAYING,    -- Partida en curso
        S_PAUSED,     -- Partida pausada (muestra puntuación)
        S_HIT,        -- Colisión / salida de carretera (parpadeo y recuperación)
        S_GAME_OVER   -- Sin vidas; muestra puntuación final
    );

    -- Puntuación en formato BCD de 4 dígitos (0000 a 9999)
    type bcd4_t is array (3 downto 0) of unsigned(3 downto 0);

    -- Patrón de 7 segmentos en orden (CA, CB, CC, CD, CE, CF, CG), activo a nivel BAJO
    subtype seg7_t is std_logic_vector(6 downto 0);

    -- Constantes de caracteres para 7 segmentos (activo en bajo: '0' = encendido)
    constant SEG_BLANK : seg7_t := "1111111";
    constant SEG_DASH  : seg7_t := "1111110";
    constant SEG_P     : seg7_t := "0011000"; -- P
    constant SEG_L     : seg7_t := "1110001"; -- L
    constant SEG_A     : seg7_t := "0001000"; -- A
    constant SEG_Y     : seg7_t := "1000100"; -- y
    constant SEG_U     : seg7_t := "1000001"; -- U
    constant SEG_S     : seg7_t := "0100100"; -- S
    constant SEG_E     : seg7_t := "0110000"; -- E
    constant SEG_N     : seg7_t := "1101010"; -- n
    constant SEG_D     : seg7_t := "1000010"; -- d
    constant SEG_C     : seg7_t := "0110001"; -- C

    -- Constantes de geometría (8 displays -> columnas 7..0, 7 = izquierda, 0 = derecha)
    constant NUM_COLS : integer := 8;

    -- Codifica un dígito BCD (0..9) a 7 segmentos (activo en bajo)
    function bcd_to_seg7(d : unsigned(3 downto 0)) return seg7_t;

end package game_pkg;

package body game_pkg is

    function bcd_to_seg7(d : unsigned(3 downto 0)) return seg7_t is
    begin
        case d is
            when "0000" => return "0000001"; -- 0
            when "0001" => return "1001111"; -- 1
            when "0010" => return "0010010"; -- 2
            when "0011" => return "0000110"; -- 3
            when "0100" => return "1001100"; -- 4
            when "0101" => return "0100100"; -- 5
            when "0110" => return "0100000"; -- 6
            when "0111" => return "0001111"; -- 7
            when "1000" => return "0000000"; -- 8
            when "1001" => return "0000100"; -- 9
            when others => return SEG_DASH;
        end case;
    end function bcd_to_seg7;

end package body game_pkg;
