# 🖥️ Processador de 16 Bits

## 📌 Sobre o projeto

Este projeto consiste no desenvolvimento de um **processador de 16 bits**, implementado em Verilog HDL e integrado por meio de um diagrama esquemático no Intel Quartus Prime.

A arquitetura foi organizada em módulos independentes, responsáveis por executar operações de armazenamento, transferência de dados, operações aritméticas e controle de instruções.

O processador possui uma unidade de controle baseada em uma máquina de estados de Moore, responsável por coordenar as etapas de busca, decodificação e execução das instruções.

O objetivo é compreender a organização interna de um processador e a comunicação entre seus principais componentes.

## 🧠 Arquitetura do processador

O sistema utiliza:

- Barramento de dados de 16 bits.
- Barramento de endereços de 8 bits.
- Memória com 256 posições de 16 bits.
- Registradores internos.
- Unidade Lógica e Aritmética (ULA).
- Multiplexadores.
- Unidade de controle sequencial.

## 🧩 Módulos desenvolvidos

A arquitetura foi dividida em módulos para facilitar a organização e a integração do circuito.

| Módulo | Função |
|---|---|
| `PC` | Armazena o endereço da próxima instrução |
| `MAR` | Armazena o endereço utilizado no acesso à memória |
| `MDR` | Armazena os dados transferidos da memória ou para ela |
| `IR` | Armazena a instrução atual e separa opcode e endereço |
| `AC` | Acumulador responsável pelo armazenamento de resultados |
| `ULA` | Executa operações aritméticas |
| `MEMORIA` | Armazena instruções e dados |
| `CONTROLE` | Coordena a execução das instruções |
| `MUX_MAR` | Seleciona o endereço enviado ao MAR |
| `MUX_MDR` | Seleciona os dados enviados ao MDR |
| `MUX_AC` | Seleciona os dados enviados ao acumulador |

## ⚙️ Conjunto de instruções

O processador possui cinco instruções implementadas, identificadas por seus respectivos códigos de operação (*opcodes*).

| Opcode | Instrução | Descrição |
|:---:|---|---|
| `00` | ADD | Soma o operando ao conteúdo do acumulador |
| `01` | STORE | Armazena o conteúdo do acumulador na memória |
| `02` | LOAD | Carrega um valor da memória no acumulador |
| `03` | JUMP | Realiza um desvio para um endereço especificado |
| `04` | JNEG | Realiza um desvio condicional quando o indicador de negativo está ativo |

## 🔄 Ciclo de execução

A unidade de controle utiliza uma máquina de estados de Moore para coordenar o funcionamento do processador.

O ciclo de execução é dividido em etapas:

**1. FETCH — Busca da instrução**

O endereço armazenado no contador de programa é encaminhado ao registrador de endereço de memória. A memória disponibiliza a instrução correspondente.

**2. FETCH IR — Armazenamento da instrução**

A instrução é carregada no registrador IR, que separa o opcode do endereço do operando.

**3. DECODE — Decodificação**

A unidade de controle analisa o opcode e determina qual operação deverá ser realizada.

**4. EXECUTE — Execução**

Os sinais de controle habilitam os registradores, multiplexadores, memória e ULA de acordo com a instrução selecionada.

**5. Próxima instrução**

Após a execução, o processador retorna ao estado de busca para iniciar o próximo ciclo, respeitando os desvios quando aplicáveis.

## ➕ Unidade Lógica e Aritmética (ULA)

A ULA implementada realiza a operação de soma entre dois operandos de 16 bits.

Além do resultado, o módulo disponibiliza um sinal chamado `negativo`, obtido a partir do bit mais significativo do resultado (`resultado[15]`).

Esse sinal é utilizado pela unidade de controle na implementação da instrução condicional JNEG.

## 💾 Memória

A memória possui 256 posições, cada uma com capacidade de 16 bits.

Ela armazena tanto as instruções quanto os dados utilizados pelo processador.

O código inclui uma inicialização com um pequeno programa de demonstração, contendo operações de LOAD, ADD, STORE e JUMP, além de valores iniciais para os dados.

## 🛠️ Tecnologias utilizadas

- Verilog HDL
- Intel Quartus Prime
- FPGA Cyclone V
- Arquitetura de processadores
- Máquinas de estados de Moore
- Registradores digitais
- Multiplexadores
- Unidade Lógica e Aritmética
- Memória de dados e instruções
- Diagrama esquemático (BDF)
- Simulação digital

## 📁 Organização dos arquivos

| Arquivo | Descrição |
|---|---|
| `Processador_16bits.bdf` | Diagrama esquemático principal |
| `PC.v` | Implementação do contador de programa |
| `MAR.v` | Registrador de endereço |
| `MDR.v` | Registrador de dados |
| `IR.v` | Registrador de instrução |
| `AC.v` | Acumulador |
| `ULA.v` | Unidade Lógica e Aritmética |
| `MEMORIA.v` | Implementação da memória |
| `CONTROLE.v` | Unidade de controle |
| `MUX_MAR.v` | Multiplexador de endereços |
| `MUX_MDR.v` | Multiplexador de dados |
| `MUX_AC.v` | Multiplexador do acumulador |
| `Waveform.vwf` | Arquivo de formas de onda para simulação |

## ▶️ Como executar

1. Abra `Processador_16bits.qpf` no Intel Quartus Prime.
2. Verifique os módulos Verilog e suas conexões.
3. Abra `Processador_16bits.bdf` para visualizar a arquitetura completa.
4. Execute a compilação do projeto.
5. Utilize `Waveform.vwf` para acompanhar os sinais internos durante a simulação.

## 🎯 Conceitos aplicados

- Arquitetura e organização de computadores;
- Ciclo de busca, decodificação e execução;
- Máquinas de estados finitos;
- Registradores e barramentos;
- Operações aritméticas;
- Memória e transferência de dados;
- Desvios condicionais e incondicionais;
- Integração de módulos digitais.

---
