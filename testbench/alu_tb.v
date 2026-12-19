
module alu_tb;

reg [3:0] A, B;
reg [2:0] Op;

wire [3:0] Y;
wire Zero;

integer errors;

alu DUT (
    .A(A),
    .B(B),
    .Op(Op),
    .Y(Y),
    .Zero(Zero)
);

// Task to apply inputs and verify outputs
task check_alu;
    input [3:0] a_in;
    input [3:0] b_in;
    input [2:0] op_in;
    input [3:0] expected_y;
    input expected_zero;

    begin
        A = a_in;
        B = b_in;
        Op = op_in;

        #10;

        if ((Y !== expected_y) || (Zero !== expected_zero)) begin
            $display("FAIL: A=%b B=%b Op=%b | Y=%b Zero=%b",
                     A, B, Op, Y, Zero);
            errors = errors + 1;
        end
        else begin
            $display("PASS: A=%b B=%b Op=%b | Y=%b Zero=%b",
                     A, B, Op, Y, Zero);
        end
    end
endtask

initial begin

    $dumpfile("simulation/alu.vcd");
    $dumpvars(0, alu_tb);

    errors = 0;

    // Arithmetic operations
    check_alu(4'b0101, 4'b0011, 3'b000, 4'b1000, 1'b0);
    check_alu(4'b0101, 4'b0011, 3'b001, 4'b0010, 1'b0);

    // Logic operations
    check_alu(4'b0101, 4'b0011, 3'b010, 4'b0001, 1'b0);
    check_alu(4'b0101, 4'b0011, 3'b011, 4'b0111, 1'b0);
    check_alu(4'b0101, 4'b0011, 3'b100, 4'b0110, 1'b0);
    check_alu(4'b0101, 4'b0011, 3'b101, 4'b1010, 1'b0);

    // Boundary cases
    check_alu(4'b1111, 4'b0001, 3'b000, 4'b0000, 1'b1);
    check_alu(4'b0011, 4'b0011, 3'b001, 4'b0000, 1'b1);
    check_alu(4'b0000, 4'b0000, 3'b010, 4'b0000, 1'b1);
    check_alu(4'b0000, 4'b0001, 3'b001, 4'b1111, 1'b0);

    // Invalid opcodes
    check_alu(4'b0101, 4'b0011, 3'b110, 4'b0000, 1'b1);
    check_alu(4'b0101, 4'b0011, 3'b111, 4'b0000, 1'b1);

    $display("--------------------------------");
    $display("Total errors: %0d", errors);

    if (errors == 0)
        $display("ALL TESTS PASSED!");
    else
        $display("TESTING FAILED!");

    $finish;

end

endmodule
