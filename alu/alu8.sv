module alu(
    output logic [7:0] result,
    input logic [7:0] a, b,
    input logic [2:0] op
);
    logic [7:0] math;
    logic cout;

    adder8 add(.a(a), .b(b), .op(op[0]), .sum(math), .cout(cout));

    always_comb begin
        case (op)
            3'b000, 3'b001: result = math;
            3'b010: result = a & b;
            3'b011: result = a | b;
            3'b100: result = a ^ b;
            default: result = 0;
        endcase
    end
endmodule

module alu_tb;
    logic [7:0] a, b, result;
    logic [2:0] op;

    alu dut(.a(a), .b(b), .op(op), .result(result));

    initial begin
        a = 12; b = 10;
        op = 3'b000; #10 $display("add %0d", result);
        op = 3'b001; #10 $display("sub %0d", result);
        op = 3'b010; #10 $display("and %b", result);
        op = 3'b011; #10 $display("or  %b", result);
        op = 3'b100; #10 $display("xor %b", result);
    end
endmodule