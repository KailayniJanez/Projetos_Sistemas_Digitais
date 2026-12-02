
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

ENTITY vga_display IS
    PORT (
        clk        : IN  STD_LOGIC;
        h_counter  : IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
        v_counter  : IN  STD_LOGIC_VECTOR(9 DOWNTO 0);
        tabuleiro  : IN  STD_LOGIC_VECTOR(17 DOWNTO 0);

        score1     : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        score2     : IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
        game_over  : IN  STD_LOGIC;

        vga_r      : OUT STD_LOGIC;
        vga_g      : OUT STD_LOGIC;
        vga_b      : OUT STD_LOGIC
    );
END vga_display;

ARCHITECTURE rtl OF vga_display IS

    CONSTANT X_INICIO  : INTEGER := 140;
    CONSTANT Y_INICIO  : INTEGER := 60;
    CONSTANT TAM_CEL   : INTEGER := 120;
    CONSTANT ESP_LINHA : INTEGER := 5;

    CONSTANT TAM_MARCA : INTEGER := 60;
    CONSTANT ESP_MARCA : INTEGER := 7;

    SIGNAL x : INTEGER RANGE 0 TO 1023;
    SIGNAL y : INTEGER RANGE 0 TO 1023;

    -- Segmentos do display numerico
    -- Ordem: a b c d e f g

    FUNCTION segmentos(
        numero : STD_LOGIC_VECTOR(3 DOWNTO 0)
    ) RETURN STD_LOGIC_VECTOR IS

        VARIABLE s : STD_LOGIC_VECTOR(6 DOWNTO 0);

    BEGIN

        CASE numero IS
            WHEN "0000" => s := "1111110"; -- 0
            WHEN "0001" => s := "0110000"; -- 1
            WHEN "0010" => s := "1101101"; -- 2
            WHEN "0011" => s := "1111001"; -- 3
            WHEN "0100" => s := "0110011"; -- 4
            WHEN "0101" => s := "1011011"; -- 5
            WHEN "0110" => s := "1011111"; -- 6
            WHEN "0111" => s := "1110000"; -- 7
            WHEN "1000" => s := "1111111"; -- 8
            WHEN "1001" => s := "1111011"; -- 9
            WHEN OTHERS => s := "0000001";
        END CASE;

        RETURN s;

    END FUNCTION;


    -- Fonte simples 5x7 para a mensagem GAME OVER.
    -- Indices: 0=G, 1=A, 2=M, 3=E, 4=O, 5=V, 6=R.

    FUNCTION linha_letra(
        caractere : INTEGER;
        linha     : INTEGER
    ) RETURN STD_LOGIC_VECTOR IS

        VARIABLE g : STD_LOGIC_VECTOR(4 DOWNTO 0);

    BEGIN

        g := "00000";

        CASE caractere IS

            WHEN 0 => -- G
                CASE linha IS
                    WHEN 0 => g := "01110";
                    WHEN 1 => g := "10001";
                    WHEN 2 => g := "10000";
                    WHEN 3 => g := "10111";
                    WHEN 4 => g := "10001";
                    WHEN 5 => g := "10001";
                    WHEN 6 => g := "01110";
                    WHEN OTHERS => NULL;
                END CASE;

            WHEN 1 => -- A
                CASE linha IS
                    WHEN 0 => g := "01110";
                    WHEN 1 => g := "10001";
                    WHEN 2 => g := "10001";
                    WHEN 3 => g := "11111";
                    WHEN 4 => g := "10001";
                    WHEN 5 => g := "10001";
                    WHEN 6 => g := "10001";
                    WHEN OTHERS => NULL;
                END CASE;

            WHEN 2 => -- M
                CASE linha IS
                    WHEN 0 => g := "10001";
                    WHEN 1 => g := "11011";
                    WHEN 2 => g := "10101";
                    WHEN 3 => g := "10101";
                    WHEN 4 => g := "10001";
                    WHEN 5 => g := "10001";
                    WHEN 6 => g := "10001";
                    WHEN OTHERS => NULL;
                END CASE;

            WHEN 3 => -- E
                CASE linha IS
                    WHEN 0 => g := "11111";
                    WHEN 1 => g := "10000";
                    WHEN 2 => g := "10000";
                    WHEN 3 => g := "11110";
                    WHEN 4 => g := "10000";
                    WHEN 5 => g := "10000";
                    WHEN 6 => g := "11111";
                    WHEN OTHERS => NULL;
                END CASE;

            WHEN 4 => -- O
                CASE linha IS
                    WHEN 0 => g := "01110";
                    WHEN 1 => g := "10001";
                    WHEN 2 => g := "10001";
                    WHEN 3 => g := "10001";
                    WHEN 4 => g := "10001";
                    WHEN 5 => g := "10001";
                    WHEN 6 => g := "01110";
                    WHEN OTHERS => NULL;
                END CASE;

            WHEN 5 => -- V
                CASE linha IS
                    WHEN 0 => g := "10001";
                    WHEN 1 => g := "10001";
                    WHEN 2 => g := "10001";
                    WHEN 3 => g := "10001";
                    WHEN 4 => g := "01010";
                    WHEN 5 => g := "01010";
                    WHEN 6 => g := "00100";
                    WHEN OTHERS => NULL;
                END CASE;

            WHEN 6 => -- R
                CASE linha IS
                    WHEN 0 => g := "11110";
                    WHEN 1 => g := "10001";
                    WHEN 2 => g := "10001";
                    WHEN 3 => g := "11110";
                    WHEN 4 => g := "10100";
                    WHEN 5 => g := "10010";
                    WHEN 6 => g := "10001";
                    WHEN OTHERS => NULL;
                END CASE;

            WHEN OTHERS =>
                g := "00000";

        END CASE;

        RETURN g;

    END FUNCTION;


BEGIN

    x <= TO_INTEGER(UNSIGNED(h_counter));
    y <= TO_INTEGER(UNSIGNED(v_counter));

    PROCESS(clk)

        VARIABLE px, py : INTEGER;
        VARIABLE celula : INTEGER;
        VARIABLE indice : INTEGER;

        VARIABLE dx, dy : INTEGER;

        VARIABLE desenhar_linha : BOOLEAN;
        VARIABLE desenhar_x     : BOOLEAN;
        VARIABLE desenhar_o     : BOOLEAN;

        VARIABLE desenhar_numero1 : BOOLEAN;
        VARIABLE desenhar_numero2 : BOOLEAN;

        VARIABLE s1, s2 : STD_LOGIC_VECTOR(6 DOWNTO 0);

        VARIABLE red_pixel   : STD_LOGIC;
        VARIABLE green_pixel : STD_LOGIC;
        VARIABLE blue_pixel  : STD_LOGIC;

        VARIABLE local_x : INTEGER;
        VARIABLE local_y : INTEGER;

        VARIABLE caractere : INTEGER;
        VARIABLE coluna_letra : INTEGER;
        VARIABLE linha_letra_num : INTEGER;
        VARIABLE g : STD_LOGIC_VECTOR(4 DOWNTO 0);
        VARIABLE desenhar_texto : BOOLEAN;

    BEGIN

        IF rising_edge(clk) THEN

            px := x;
            py := y;

            -- Fundo preto
            red_pixel   := '0';
            green_pixel := '0';
            blue_pixel  := '0';

            s1 := segmentos(score1);
            s2 := segmentos(score2);

            -- =================================================
            -- PLACAR DO JOGADOR X
            -- =================================================

            -- Simbolo X azul
            IF (px >= 170) AND (px < 210) AND
               (py >= 10) AND (py < 50) THEN

                local_x := px - 170;
                local_y := py - 10;

                IF (ABS(local_x - local_y) <= 3) OR
                   (ABS((39 - local_x) - local_y) <= 3) THEN

                    red_pixel   := '0';
                    green_pixel := '1';
                    blue_pixel  := '1';

                END IF;
            END IF;

            -- Numero do placar X
            IF (px >= 225) AND (px < 265) AND
               (py >= 10) AND (py < 50) THEN

                local_x := px - 225;
                local_y := py - 10;

                desenhar_numero1 := FALSE;

                -- Segmento A
                IF (local_y >= 0) AND (local_y <= 4) AND
                   (local_x >= 8) AND (local_x <= 31) AND
                   (s1(6) = '1') THEN
                    desenhar_numero1 := TRUE;
                END IF;

                -- Segmento G
                IF (local_y >= 18) AND (local_y <= 22) AND
                   (local_x >= 8) AND (local_x <= 31) AND
                   (s1(0) = '1') THEN
                    desenhar_numero1 := TRUE;
                END IF;

                -- Segmento D
                IF (local_y >= 35) AND (local_y <= 39) AND
                   (local_x >= 8) AND (local_x <= 31) AND
                   (s1(3) = '1') THEN
                    desenhar_numero1 := TRUE;
                END IF;

                -- Segmento F
                IF (local_x >= 3) AND (local_x <= 7) AND
                   (local_y >= 5) AND (local_y <= 17) AND
                   (s1(1) = '1') THEN
                    desenhar_numero1 := TRUE;
                END IF;

                -- Segmento B
                IF (local_x >= 32) AND (local_x <= 36) AND
                   (local_y >= 5) AND (local_y <= 17) AND
                   (s1(5) = '1') THEN
                    desenhar_numero1 := TRUE;
                END IF;

                -- Segmento E
                IF (local_x >= 3) AND (local_x <= 7) AND
                   (local_y >= 23) AND (local_y <= 34) AND
                   (s1(2) = '1') THEN
                    desenhar_numero1 := TRUE;
                END IF;

                -- Segmento C
                IF (local_x >= 32) AND (local_x <= 36) AND
                   (local_y >= 23) AND (local_y <= 34) AND
                   (s1(4) = '1') THEN
                    desenhar_numero1 := TRUE;
                END IF;

                IF desenhar_numero1 THEN
                    red_pixel   := '0';
                    green_pixel := '1';
                    blue_pixel  := '1';
                END IF;

            END IF;

            -- =================================================
            -- PLACAR DO JOGADOR O
            -- =================================================

            -- Simbolo O rosa
            IF (px >= 350) AND (px < 390) AND
               (py >= 10) AND (py < 50) THEN

                local_x := px - 370;
                local_y := py - 30;

                IF ABS(
                    local_x * local_x +
                    local_y * local_y - 225
                ) <= 90 THEN

                    red_pixel   := '1';
                    green_pixel := '0';
                    blue_pixel  := '1';

                END IF;
            END IF;

            -- Numero do placar O
            IF (px >= 405) AND (px < 445) AND
               (py >= 10) AND (py < 50) THEN

                local_x := px - 405;
                local_y := py - 10;

                desenhar_numero2 := FALSE;

                -- Segmento A
                IF (local_y >= 0) AND (local_y <= 4) AND
                   (local_x >= 8) AND (local_x <= 31) AND
                   (s2(6) = '1') THEN
                    desenhar_numero2 := TRUE;
                END IF;

                -- Segmento G
                IF (local_y >= 18) AND (local_y <= 22) AND
                   (local_x >= 8) AND (local_x <= 31) AND
                   (s2(0) = '1') THEN
                    desenhar_numero2 := TRUE;
                END IF;

                -- Segmento D
                IF (local_y >= 35) AND (local_y <= 39) AND
                   (local_x >= 8) AND (local_x <= 31) AND
                   (s2(3) = '1') THEN
                    desenhar_numero2 := TRUE;
                END IF;

                -- Segmento F
                IF (local_x >= 3) AND (local_x <= 7) AND
                   (local_y >= 5) AND (local_y <= 17) AND
                   (s2(1) = '1') THEN
                    desenhar_numero2 := TRUE;
                END IF;

                -- Segmento B
                IF (local_x >= 32) AND (local_x <= 36) AND
                   (local_y >= 5) AND (local_y <= 17) AND
                   (s2(5) = '1') THEN
                    desenhar_numero2 := TRUE;
                END IF;

                -- Segmento E
                IF (local_x >= 3) AND (local_x <= 7) AND
                   (local_y >= 23) AND (local_y <= 34) AND
                   (s2(2) = '1') THEN
                    desenhar_numero2 := TRUE;
                END IF;

                -- Segmento C
                IF (local_x >= 32) AND (local_x <= 36) AND
                   (local_y >= 23) AND (local_y <= 34) AND
                   (s2(4) = '1') THEN
                    desenhar_numero2 := TRUE;
                END IF;

                IF desenhar_numero2 THEN
                    red_pixel   := '1';
                    green_pixel := '0';
                    blue_pixel  := '1';
                END IF;

            END IF;

            -- =================================================
            -- TABULEIRO
            -- =================================================

            desenhar_linha := FALSE;

            IF (px >= X_INICIO) AND
               (px <= X_INICIO + 3*TAM_CEL) AND
               (py >= Y_INICIO) AND
               (py <= Y_INICIO + 3*TAM_CEL) THEN

                IF (ABS(px - (X_INICIO + TAM_CEL)) <= ESP_LINHA) OR
                   (ABS(px - (X_INICIO + 2*TAM_CEL)) <= ESP_LINHA) OR
                   (ABS(py - (Y_INICIO + TAM_CEL)) <= ESP_LINHA) OR
                   (ABS(py - (Y_INICIO + 2*TAM_CEL)) <= ESP_LINHA) THEN

                    desenhar_linha := TRUE;

                END IF;

            END IF;

            IF desenhar_linha THEN

                red_pixel   := '1';
                green_pixel := '1';
                blue_pixel  := '1';

            ELSE

                IF (px >= X_INICIO) AND
                   (px < X_INICIO + 3*TAM_CEL) AND
                   (py >= Y_INICIO) AND
                   (py < Y_INICIO + 3*TAM_CEL) THEN

                    celula :=
                        ((py - Y_INICIO) / TAM_CEL) * 3 +
                        ((px - X_INICIO) / TAM_CEL);

                    indice := celula * 2;

                    dx := (px - X_INICIO) MOD TAM_CEL;
                    dy := (py - Y_INICIO) MOD TAM_CEL;

                    desenhar_x := FALSE;
                    desenhar_o := FALSE;

                    -- Desenho do X
                    IF (ABS(dx - dy) <= ESP_MARCA) OR
                       (ABS((TAM_CEL - 1 - dx) - dy) <= ESP_MARCA) THEN

                        IF tabuleiro(indice + 1 DOWNTO indice) = "01" THEN
                            desenhar_x := TRUE;
                        END IF;

                    END IF;

                    -- Desenho do O
                    IF tabuleiro(indice + 1 DOWNTO indice) = "10" THEN

                        IF ABS(
                            (dx - (TAM_CEL / 2)) *
                            (dx - (TAM_CEL / 2)) +
                            (dy - (TAM_CEL / 2)) *
                            (dy - (TAM_CEL / 2)) -
                            (TAM_MARCA / 2) * (TAM_MARCA / 2)
                        ) <= TAM_MARCA * ESP_MARCA THEN

                            desenhar_o := TRUE;

                        END IF;

                    END IF;

                    -- Cores dos jogadores
                    IF desenhar_x THEN
                        red_pixel   := '0';
                        green_pixel := '1';
                        blue_pixel  := '1';
                    END IF;

                    IF desenhar_o THEN
                        red_pixel   := '1';
                        green_pixel := '0';
                        blue_pixel  := '1';
                    END IF;

                END IF;

            END IF;

            -- =================================================
            -- MENSAGEM GAME OVER EM VERMELHO
            -- =================================================

            IF game_over = '1' THEN

                IF (px >= 194) AND (px < 446) AND
                   (py >= 435) AND (py < 463) THEN

                    caractere := (px - 194) / 28;
                    coluna_letra := ((px - 194) MOD 28) / 4;
                    linha_letra_num := (py - 435) / 4;

                    desenhar_texto := FALSE;

                    -- GAME [espaco] OVER
                    IF (caractere <= 8) AND
                       (coluna_letra < 5) AND
                       (linha_letra_num < 7) THEN

                        IF caractere = 4 THEN
                            g := "00000";
                        ELSIF caractere < 4 THEN
                            g := linha_letra(caractere, linha_letra_num);
                        ELSIF caractere = 5 THEN
                            g := linha_letra(4, linha_letra_num);
                        ELSIF caractere = 6 THEN
                            g := linha_letra(5, linha_letra_num);
                        ELSIF caractere = 7 THEN
                            g := linha_letra(3, linha_letra_num);
                        ELSE
                            g := linha_letra(6, linha_letra_num);
                        END IF;

                        IF g(4 - coluna_letra) = '1' THEN
                            desenhar_texto := TRUE;
                        END IF;

                    END IF;

                    IF desenhar_texto THEN
                        red_pixel   := '1';
                        green_pixel := '0';
                        blue_pixel  := '0';
                    END IF;

                END IF;

            END IF;

            -- Saidas RGB
            vga_r <= red_pixel;
            vga_g <= green_pixel;
            vga_b <= blue_pixel;

        END IF;

    END PROCESS;

END rtl;
