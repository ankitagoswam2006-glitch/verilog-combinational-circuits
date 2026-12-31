module tb_mux16x1;
    reg  [15:0] d;
    reg  [3:0]  sel;
    wire        y;
    integer i;
    integer errors;

    mux16x1 dut (.d(d), .sel(sel), .y(y));

    task check_all_selects;
        input [15:0] pattern;
        begin
            d = pattern;
            for (i = 0; i < 16; i = i + 1) begin
                sel = i;
                #5;
                if (y !== d[sel]) begin
                    $display("FAIL: d=%h sel=%0d y=%b expected=%b",
                             d, sel, y, d[sel]);
                    errors = errors + 1;
                end
            end
        end
    endtask

    initial begin
        errors = 0;
        $display("16x1 MUX test started");
        check_all_selects(16'hA5C3);
        check_all_selects(16'h0000);
        check_all_selects(16'hFFFF);
        check_all_selects(16'hAAAA);
        check_all_selects(16'h5555);

        if (errors == 0)
            $display("PASS: all 80 select checks passed.");
        else
            $display("FAIL: %0d errors found.", errors);
        $finish;
    end
endmodule
