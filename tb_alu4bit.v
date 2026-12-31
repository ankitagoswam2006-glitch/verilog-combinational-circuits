module tb_alu4bit;
    reg [3:0] a, b;
    reg [2:0] op;
    wire [4:0] result;
    integer i, j, k;
    integer errors;
    reg [4:0] expected;

    alu4bit dut (.a(a), .b(b), .op(op), .result(result));

    function [4:0] reference_alu;
        input [3:0] fa, fb;
        input [2:0] fop;
        begin
            case (fop)
                3'b000: reference_alu = {1'b0, fa} + {1'b0, fb};
                3'b001: reference_alu = {1'b0, fa} - {1'b0, fb};
                3'b010: reference_alu = {1'b0, (fa & fb)};
                3'b011: reference_alu = {1'b0, (fa | fb)};
                3'b100: reference_alu = {1'b0, (fa ^ fb)};
                3'b101: reference_alu = {1'b0, (~fa)};
                3'b110: reference_alu = {1'b0, (fa << fb[1:0])};
                3'b111: reference_alu = {1'b0, (fa >> fb[1:0])};
                default: reference_alu = 5'b00000;
            endcase
        end
    endfunction

    initial begin
        errors = 0;
        $display("4-bit ALU exhaustive test started");
        for (k = 0; k < 8; k = k + 1) begin
            op = k;
            for (i = 0; i < 16; i = i + 1) begin
                for (j = 0; j < 16; j = j + 1) begin
                    a = i;
                    b = j;
                    #1;
                    expected = reference_alu(a, b, op);
                    if (result !== expected) begin
                        $display("FAIL op=%b a=%h b=%h got=%h expected=%h",
                                 op, a, b, result, expected);
                        errors = errors + 1;
                    end
                end
            end
        end

        if (errors == 0)
            $display("PASS: all 2048 ALU input/operation tests passed.");
        else
            $display("FAIL: %0d errors found.", errors);
        $finish;
    end
endmodule
