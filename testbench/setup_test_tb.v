
module setup_test_tb;

reg a, b;
wire y;

setup_test DUT (
    .a(a),
    .b(b),
    .y(y)
);

initial begin

    $dumpfile("simulation/setup_test.vcd");
    $dumpvars(0, setup_test_tb);

    $monitor("Time=%0t | A=%b B=%b Y=%b",
              $time, a, b, y);

    a = 0; b = 0;
    #10;

    a = 0; b = 1;
    #10;

    a = 1; b = 0;
    #10;

    a = 1; b = 1;
    #10;

    $finish;

end

endmodule
