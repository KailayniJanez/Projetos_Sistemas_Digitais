# 🚨 Circuito Digital de Alarme

## 📌 Sobre o projeto

Este projeto consiste na implementação de um circuito digital de alarme utilizando componentes lógicos e elementos de memória.

Diferentemente de um circuito puramente combinacional, a implementação utiliza flip-flops do tipo D, permitindo armazenar estados e trabalhar com comportamento sequencial.

O circuito foi desenvolvido diretamente no **Block Diagram/Schematic File (BDF)** do Intel Quartus Prime, utilizando os componentes disponíveis na biblioteca do programa.

## ⚙️ Estrutura e funcionamento

O diagrama esquemático apresenta a integração de diferentes componentes digitais:

| Componente | Função |
|---|---|
| AND2 | Realiza operação lógica AND entre duas entradas |
| AND3 | Realiza operação lógica AND entre três entradas |
| OR4 | Realiza operação lógica OR entre quatro entradas |
| NOT | Inverte o nível lógico de um sinal |
| DFF | Armazena um estado lógico utilizando flip-flop tipo D |
| VCC | Fornece nível lógico alto |

O circuito utiliza esses elementos para construir sua lógica de controle e armazenamento de estados.

## 🔌 Entradas e saídas

O projeto possui uma saída identificada como `LEDR0`, utilizada para representar o estado lógico do circuito.

As conexões e os componentes podem ser visualizados diretamente no diagrama `Alarme.bdf`.

## 🛠️ Tecnologias utilizadas

- Intel Quartus Prime
- Diagrama esquemático (BDF)
- Portas lógicas digitais
- Flip-flops tipo D
- FPGA Cyclone V

## 📁 Organização dos arquivos

| Arquivo | Descrição |
|---|---|
| `Alarme.bdf` | Diagrama esquemático completo |
| `Alarme.qpf` | Arquivo principal do projeto |
| `Alarme.qsf` | Configurações do projeto e dispositivo FPGA |

## ▶️ Como executar

1. Abra o arquivo `Alarme.qpf` no Intel Quartus Prime.
2. Abra `Alarme.bdf` para visualizar a implementação.
3. Verifique as conexões entre os componentes.
4. Execute a compilação para verificar o circuito.

## 🎯 Conceitos aplicados

- Portas lógicas;
- Lógica combinacional;
- Circuitos sequenciais;
- Flip-flops;
- Armazenamento de estados;
- Desenvolvimento de circuitos por diagramas esquemáticos.

## 🎥 Demonstração do projeto

Confira o vídeo abaixo para visualizar o funcionamento do projeto na prática:

▶️ **[Assistir ao vídeo de demonstração](https://drive.google.com/file/d/1_XHd7jKFu2B2L1aDolvkxgnwg7rpobRB/view?usp=sharing)**

---
