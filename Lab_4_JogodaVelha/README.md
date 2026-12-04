# 🎮 Jogo da Velha em FPGA com Interface VGA

## 📌 Sobre o projeto

Este projeto consiste no desenvolvimento de um **jogo da velha utilizando FPGA**, com interface gráfica apresentada em um monitor por meio da comunicação VGA.

O sistema permite realizar jogadas utilizando as entradas físicas da placa, acompanhar o estado do tabuleiro por LEDs e visualizar os elementos do jogo na tela.

Além da lógica tradicional do jogo, foram implementados recursos adicionais, como identificação automática de vitória, empate, encerramento de partida e sistema de pontuação.

O projeto integra diferentes módulos de hardware, combinando lógica de controle, armazenamento de dados e geração de sinais de vídeo.

## 🎮 Funcionalidades

- Tabuleiro com nove posições.
- Seleção das posições por meio das chaves da FPGA.
- Alternância entre os dois jogadores por entrada de controle.
- Identificação das posições ocupadas.
- Verificação das oito possibilidades de vitória.
- Detecção automática de empate.
- Identificação de fim de partida (*Game Over*).
- Reinicialização para uma nova partida.
- Placar individual dos jogadores.
- Exibição gráfica do jogo por meio da saída VGA.
- Representação do estado do tabuleiro por LEDs.

## 🧠 Lógica do jogo

O módulo principal `PicTacToegf` é responsável pelo gerenciamento das jogadas e pelo armazenamento do tabuleiro.

Cada uma das nove posições utiliza dois bits, armazenados no barramento `board[17:0]`.

| Valor | Representação |
| :---: | ------------- |
|  `00` | Posição vazia |
|  `01` | Jogador 1 (X) |
|  `10` | Jogador 2 (O) |

A cada jogada, o circuito verifica se a posição selecionada está disponível. Caso esteja vazia, o valor correspondente ao jogador é armazenado.

O sistema também verifica linhas, colunas e diagonais para identificar uma vitória.

### 🏆 Sistema de pontuação

O projeto possui dois contadores de pontuação:

- `score1`: pontuação do jogador 1.
- `score2`: pontuação do jogador 2.

Quando uma vitória é identificada, o placar correspondente é incrementado. Um mecanismo de controle impede que a mesma partida seja contabilizada mais de uma vez.

Uma nova partida permite reiniciar o tabuleiro sem apagar o placar acumulado.

## 🖥️ Interface gráfica VGA

A interface visual é desenvolvida pelo módulo `vga_display`, escrito em VHDL.

A geração dos sinais de vídeo é integrada ao módulo `VGA_SYNC`, responsável pelo sincronismo horizontal e vertical.

O sistema também utiliza o módulo `Video_PLL` para gerar o clock necessário à interface de vídeo.

Os sinais RGB são utilizados para representar os elementos gráficos na tela.

## 🔌 Entradas e saídas principais

| Sinal               | Função                          |
| ------------------- | ------------------------------- |
| `KEY[1]`            | Clock/controle das jogadas      |
| `KEY[0]`            | Reset                           |
| `SW[4]`             | Seleção do jogador              |
| `SW[3:0]`           | Seleção da posição do tabuleiro |
| `SW[9]`             | Solicitação de nova partida     |
| `board[17:0]`       | Estado das nove posições        |
| `leds[8:0]`         | Indicação das posições ocupadas |
| `win1`              | Vitória do jogador 1            |
| `win2`              | Vitória do jogador 2            |
| `draw`              | Indicação de empate             |
| `game_over`         | Indicação de fim de partida     |
| `score1` e `score2` | Pontuação dos jogadores         |

## 🧩 Organização dos módulos

| Módulo              | Responsabilidade                                          |
| ------------------- | --------------------------------------------------------- |
| `PicTacToegf.v`     | Controle das jogadas, tabuleiro, vitória, empate e placar |
| `vga_display.vhd`   | Renderização dos elementos gráficos                       |
| `VGA_SYNC.vhd`      | Geração dos sinais de sincronismo VGA                     |
| `Video_PLL_0002.v`  | Geração do clock de vídeo                                 |
| `Jogo_da_Velha.bdf` | Integração dos módulos no diagrama principal              |

## 🛠️ Tecnologias utilizadas

- Verilog HDL
- VHDL
- Intel Quartus Prime
- FPGA Cyclone V
- Interface VGA
- PLL
- Diagramas esquemáticos (BDF)

## ▶️ Como executar

1. Abra `Jogo_da_Velha.qpf` no Intel Quartus Prime.
2. Verifique se todos os módulos HDL e arquivos auxiliares estão presentes.
3. Compile o projeto.
4. Programe a FPGA com o arquivo de configuração gerado.
5. Conecte um monitor à saída VGA.
6. Utilize as entradas físicas para realizar as jogadas.

## 🎯 Conceitos aplicados

- Máquinas de estados e lógica sequencial;
- Armazenamento e manipulação de dados;
- Comparação de estados;
- Contadores digitais;
- Controle de fluxo;
- Comunicação VGA;
- Geração de sinais de vídeo;
- Integração de módulos em FPGA.

## 🎥 Demonstração do projeto

Confira o vídeo abaixo para visualizar o funcionamento do projeto na prática:

▶️ **[Assistir ao vídeo de demonstração - Ganhador X](https://drive.google.com/file/d/1G2Yk53NViEpXMJT9TkQ3v5pOvHJBBntV/view?usp=sharing)**
▶️ **[Assistir ao vídeo de demonstração - Ganhador O](https://drive.google.com/file/d/1B-_S4p8J8hvcQQRItlt41Hu3491yrAyS/view?usp=sharing)**

---
