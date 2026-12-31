module tb_decoder3x8;
    reg en;
    reg [2:0] a;
    wire [7:0] y;
    integer i;
    integer errors;
    reg [7:0] expected;

    decoder3x8 dut (.en(en), .a(a), .y(y));

    initial begin
        errors = 0;
        $display("3:8 decoder test started");

        en = 1'b0;
        for (i = 0; i < 8; i = i + 1) begin
            a = i;
            #5;
            if (y !== 8'b0) begin
                $display("FAIL disabled: a=%b y=%b", a, y);
                errors = errors + 1;
            end
        end

        en = 1'b1;
        for (i = 0; i < 8; i = i + 1) begin
            a = i;
            expected = 8'b0000_0001 << i;
            #5;
            if (y !== expected) begin
                $display("FAIL enabled: a=%b y=%b expected=%b",
                         a, y, expected);
                errors = errors + 1;
            end
        end

        if (errors == 0)
            $display("PASS: all 16 enable/address combinations passed.");
        else
            $display("FAIL: %0d errors found.", errors);
        $finish;
    end
endmodule
