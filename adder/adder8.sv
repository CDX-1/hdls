module adder8(
    output logic [7:0] sum,
    output logic cout,
    input logic [7:0] a, b,
    input logic op
);
    logic c1, c2, c3, c4, c5, c6, c7;
    logic [7:0] b2;
    assign b2 = op ? ~b : b; // if op = 1 (subtraction), flip every bit

    full_adder fa0(.a(a[0]), .b(b2[0]), .cin(op), .sum(sum[0]), .cout(c1));
    full_adder fa1(.a(a[1]), .b(b2[1]), .cin(c1), .sum(sum[1]), .cout(c2));
    full_adder fa2(.a(a[2]), .b(b2[2]), .cin(c2), .sum(sum[2]), .cout(c3));
    full_adder fa3(.a(a[3]), .b(b2[3]), .cin(c3), .sum(sum[3]), .cout(c4));
    full_adder fa4(.a(a[4]), .b(b2[4]), .cin(c4), .sum(sum[4]), .cout(c5));
    full_adder fa5(.a(a[5]), .b(b2[5]), .cin(c5), .sum(sum[5]), .cout(c6));
    full_adder fa6(.a(a[6]), .b(b2[6]), .cin(c6), .sum(sum[6]), .cout(c7));
    full_adder fa7(.a(a[7]), .b(b2[7]), .cin(c7), .sum(sum[7]), .cout(cout));
endmodule

module adder8_tb;
    logic [7:0] a, b, sum;
    logic cout, op;

    adder8 dut(.a(a), .b(b), .op(op), .sum(sum), .cout(cout));

    initial begin
        a = 100; b = 55; op = 0;
        #10 $display("%0d + %0d = %0d", a, b, sum);

        op = 1;
        #10 $display("%0d - %0d = %0d", a, b, sum);

        a = 5; b = 7;
        #10 $display("%0d - %0d = %0d", a, b, sum);
        #10 $display("%0d - %0d = %0d", a, b, $signed(sum));
    end
endmodule