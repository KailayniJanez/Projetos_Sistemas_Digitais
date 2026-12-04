# 🔢 Decodificador para Display de 7 Segmentos

\<p align="center">   \<img src="[https://img.shields.io/badge/Verilog-HDL-blue?style=for-the-badge&logo=verilog](https://img.shields.io/badge/Verilog-HDL-blue?style=for-the-badge\&logo=verilog)" />   \<img src="[https://img.shields.io/badge/Intel-Quartus%20Prime-0071C5?style=for-the-badge&logo=intel](https://img.shields.io/badge/Intel-Quartus%20Prime-0071C5?style=for-the-badge\&logo=intel)" />   \<img src="[https://img.shields.io/badge/FPGA-Cyclone%20V-green?style=for-the-badge](https://img.shields.io/badge/FPGA-Cyclone%20V-green?style=for-the-badge)" /> \</p>

## 📌 Sobre o projeto

Este projeto consiste no desenvolvimento de um **decodificador para display de 7 segmentos**, utilizando lógica combinacional e a linguagem Verilog HDL.

O circuito recebe uma entrada binária de 4 bits e realiza sua conversão para os sete sinais necessários para representar valores numéricos e hexadecimais em um display.

O objetivo é compreender como implementar circuitos combinacionais em FPGA, trabalhando com entradas digitais, decodificação e controle de displays.

## ⚙️ Funcionamento

O sistema recebe um valor de 4 bits (`Hex_digit`), permitindo representar 16 combinações diferentes, de 0 a 15.

A partir desse valor, o módulo `DEC_7SEG` utiliza uma estrutura `case` para determinar quais segmentos devem ser acionados.

**Representações implementadas:**

| Entrada decimal |    Representação    |
| :-------------: | :-----------------: |
|       0–9       | Algarismos de 0 a 9 |
|        10       |          A          |
|        11       |          b          |
|        12       |          C          |
|        13       |          d          |
|        14       |          E          |
|        15       |          F          |

## 🧩 Estrutura do projeto

O projeto possui duas partes principais:

- **DEC_7SEG:** realiza a decodificação dos quatro bits de entrada e gera os sete sinais de saída.
- **Verilog_Lab1:** conecta as chaves da FPGA ao decodificador e direciona os sinais para o display.

Também foi desenvolvido um diagrama esquemático para representar visualmente as conexões do circuito.

## 🛠️ Tecnologias utilizadas

- Verilog HDL
- Intel Quartus Prime
- FPGA Cyclone V
- Diagrama esquemático (BDF)
- Simulação digital (Waveform)

## 📁 Organização dos arquivos

| Arquivo           | Descrição                            |
| ----------------- | ------------------------------------ |
| `DEC_7SEG.v`      | Implementação do decodificador       |
| `Verilog_Lab1.v`  | Integração das entradas e saídas     |
| `Lab_1_verilog.v` | Outra versão do módulo decodificador |
| `Lab_1.bdf`       | Diagrama esquemático                 |
| `Lab_1.vwf`       | Arquivo de simulação                 |
| `Lab_1.qpf`       | Projeto do Quartus                   |

## ▶️ Como executar

1. Abra `Lab_1.qpf` no Intel Quartus Prime.
2. Verifique o módulo principal e os arquivos Verilog.
3. Execute a compilação do projeto.
4. Utilize o arquivo `Lab_1.vwf` para visualizar o comportamento dos sinais.
5. Para testar na FPGA, altere as chaves de entrada e observe a representação no display.

## 🎯 Conceitos aplicados

- Lógica combinacional;
- Sistemas de numeração binário e hexadecimal;
- Decodificação de sinais;
- Descrição de hardware com Verilog;
- Implementação de circuitos em FPGA.

---

\<p align="center">
&#x20; Desenvolvido como atividade prática da disciplina de Sistemas Digitais.
\</p>

