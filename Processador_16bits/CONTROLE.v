
module CONTROLE (
    input wire clk,
    input wire reset,

    input wire [7:0] opcode,
    input wire negativo,

    output reg PC_Load,
    output reg PC_Inc,

    output reg MAR_Enable,
    output reg MAR_Sel,

    output reg MDR_Enable,
    output reg MDR_Sel,

    output reg IR_Enable,

    output reg AC_Enable,
    output reg AC_Sel,

    output reg Mem_Write
);

// Estados da maquina de Moore
localparam FETCH_ADDR    = 4'd0;
localparam FETCH_READ    = 4'd1;
localparam FETCH_IR      = 4'd2;
localparam DECODE        = 4'd3;
localparam OPERAND_READ  = 4'd4;
localparam LOAD_EXEC     = 4'd5;
localparam ADD_EXEC      = 4'd6;
localparam STORE_CAPTURE = 4'd7;
localparam STORE_WRITE   = 4'd8;
localparam JUMP_EXEC     = 4'd9;
localparam JNEG_TAKEN    = 4'd10;

reg [3:0] state;
reg [3:0] next_state;

// Registradores de estado
always @(posedge clk) begin
    if (reset)
        state <= FETCH_ADDR;
    else
        state <= next_state;
end

// Logica de proximo estado
always @(*) begin

    next_state = FETCH_ADDR;

    case (state)

        FETCH_ADDR:
            next_state = FETCH_READ;

        FETCH_READ:
            next_state = FETCH_IR;

        FETCH_IR:
            next_state = DECODE;

        DECODE: begin
            case (opcode)

                8'h00: next_state = OPERAND_READ; // ADD
                8'h01: next_state = STORE_CAPTURE; // STORE
                8'h02: next_state = OPERAND_READ; // LOAD
                8'h03: next_state = JUMP_EXEC; // JUMP

                8'h04: begin
                    if (negativo)
                        next_state = JNEG_TAKEN;
                    else
                        next_state = FETCH_ADDR;
                end

                default:
                    next_state = FETCH_ADDR;

            endcase
        end

        OPERAND_READ: begin
            if (opcode == 8'h02)
                next_state = LOAD_EXEC;
            else
                next_state = ADD_EXEC;
        end

        LOAD_EXEC:
            next_state = FETCH_ADDR;

        ADD_EXEC:
            next_state = FETCH_ADDR;

        STORE_CAPTURE:
            next_state = STORE_WRITE;

        STORE_WRITE:
            next_state = FETCH_ADDR;

        JUMP_EXEC:
            next_state = FETCH_ADDR;

        JNEG_TAKEN:
            next_state = FETCH_ADDR;

        default:
            next_state = FETCH_ADDR;

    endcase
end

// Saidas da maquina de Moore
always @(*) begin

    PC_Load = 1'b0;
    PC_Inc = 1'b0;

    MAR_Enable = 1'b0;
    MAR_Sel = 1'b0;

    MDR_Enable = 1'b0;
    MDR_Sel = 1'b0;

    IR_Enable = 1'b0;

    AC_Enable = 1'b0;
    AC_Sel = 1'b0;

    Mem_Write = 1'b0;

    case (state)

        FETCH_ADDR: begin
            MAR_Enable = 1'b1;
            MAR_Sel = 1'b0;
            PC_Inc = 1'b1;
        end

        FETCH_READ: begin
            MDR_Enable = 1'b1;
            MDR_Sel = 1'b0;
        end

        FETCH_IR: begin
            IR_Enable = 1'b1;
        end

        DECODE: begin
            MAR_Enable = 1'b1;
            MAR_Sel = 1'b1;
        end

        OPERAND_READ: begin
            MDR_Enable = 1'b1;
            MDR_Sel = 1'b0;
        end

        LOAD_EXEC: begin
            AC_Enable = 1'b1;
            AC_Sel = 1'b0;
        end

        ADD_EXEC: begin
            AC_Enable = 1'b1;
            AC_Sel = 1'b1;
        end

        STORE_CAPTURE: begin
            MDR_Enable = 1'b1;
            MDR_Sel = 1'b1;
        end

        STORE_WRITE: begin
            Mem_Write = 1'b1;
        end

        JUMP_EXEC: begin
            PC_Load = 1'b1;
        end

        JNEG_TAKEN: begin
            PC_Load = 1'b1;
        end

    endcase
end

endmodule
