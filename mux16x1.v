module mux2x1 (
    input  wire a,
    input  wire b,
    input  wire sel,
    output reg  y
);
    always @(*) begin
        if (sel)
            y = b;
        else
            y = a;
    end
endmodule

module mux16x1 (
    input  wire [15:0] d,
    input  wire [3:0]  sel,
    output wire        y
);
    wire [7:0] level1;
    wire [3:0] level2;
    wire [1:0] level3;

    genvar i;
    generate
        for (i = 0; i < 8; i = i + 1) begin : L1
            mux2x1 m (.a(d[2*i]), .b(d[2*i+1]), .sel(sel[0]), .y(level1[i]));
        end
        for (i = 0; i < 4; i = i + 1) begin : L2
            mux2x1 m (.a(level1[2*i]), .b(level1[2*i+1]), .sel(sel[1]), .y(level2[i]));
        end
        for (i = 0; i < 2; i = i + 1) begin : L3
            mux2x1 m (.a(level2[2*i]), .b(level2[2*i+1]), .sel(sel[2]), .y(level3[i]));
        end
    endgenerate

    mux2x1 final_mux (.a(level3[0]), .b(level3[1]), .sel(sel[3]), .y(y));
endmodule
