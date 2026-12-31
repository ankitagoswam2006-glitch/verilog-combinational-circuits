module alu4bit (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire [2:0] op,
    output reg  [4:0] result
);
    always @(*) begin
        result = 5'b00000;
        case (op)
            3'b000: result = {1'b0, a} + {1'b0, b}; // Addition
            3'b001: result = {1'b0, a} - {1'b0, b}; // Subtraction
            3'b010: result = {1'b0, (a & b)};        // Bitwise AND
            3'b011: result = {1'b0, (a | b)};        // Bitwise OR
            3'b100: result = {1'b0, (a ^ b)};        // Bitwise XOR
            3'b101: result = {1'b0, (~a)};           // Bitwise NOT of A
            3'b110: result = {1'b0, (a << b[1:0])};  // Left shift A
            3'b111: result = {1'b0, (a >> b[1:0])};  // Right shift A
            default: result = 5'b00000;
        endcase
    end
endmodule
