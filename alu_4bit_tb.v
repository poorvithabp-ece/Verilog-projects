module alu_4bit_tb;
reg [3:0] a, b;
reg [2:0] sel;
wire [3:0] result;
wire zero, carry;

alu_4bit uut (
    .a(a),
    .b(b),
    .sel(sel),
    .result(result),
    .zero(zero),
    .carry(carry)
);

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, alu_4bit_tb);
    $display("Testing 4-bit ALU");
    a = 10; b = 5; sel = 0; #10;
    $display("ADD result=%d carry=%d zero=%d", result, carry, zero);
    a = 10; b = 3; sel = 1; #10;
    $display("SUB result=%d carry=%d zero=%d", result, carry, zero);
    a = 10; b = 5; sel = 2; #10;
    $display("AND result=%d zero=%d", result, zero);
    a = 10; b = 5; sel = 3; #10;
    $display("OR result=%d zero=%d", result, zero);
    a = 10; b = 5; sel = 4; #10;
    $display("XOR result=%d zero=%d", result, zero);
    a = 10; sel = 5; #10;
    $display("NOT result=%d zero=%d", result, zero);
    $display("Test Completed");
    $finish;
end
endmodule
