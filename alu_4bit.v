module alu_4bit(
    input [3:0] a, b,
    input [2:0] sel,
    output reg [3:0] result,
    output reg zero,
    output reg carry
);
reg [4:0] temp;

always @(*)
begin
    temp = 5'b00000;
    case(sel)
        3'b000: temp = a + b;
        3'b001: temp = a - b;
        3'b010: temp = a & b;
        3'b011: temp = a | b;
        3'b100: temp = a ^ b;
        3'b101: temp = ~a;
        default: temp = 5'b00000;
    endcase
    result = temp[3:0];
    carry = temp[4];
    zero = (result == 4'b0000) ? 1'b1 : 1'b0;
end
endmodule
