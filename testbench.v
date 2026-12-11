module ALU_tb;

reg [3:0] A, B;
reg [2:0] sel;

wire [3:0] result;
wire carry;
wire zero;

ALU uut (
    .A(A),
    .B(B),
    .sel(sel),
    .result(result),
    .carry(carry),
    .zero(zero)
);

initial begin

    $dumpfile("alu.vcd");
    $dumpvars(0, ALU_tb);

    $display("-------------------------------------------");
    $display("       4-BIT ALU - 5 OPERATIONS");
    $display("-------------------------------------------");
    $display(" A     B     SEL   RESULT  CARRY  ZERO");

    // TEST 1: ADDITION
    A = 4'b0101;
    B = 4'b0011;
    sel = 3'b000;
    #10;
    $display("%b  %b  %b    %b     %b      %b",
             A, B, sel, result, carry, zero);

    // TEST 2: SUBTRACTION
    A = 4'b1000;
    B = 4'b0011;
    sel = 3'b001;
    #10;
    $display("%b  %b  %b    %b     %b      %b",
             A, B, sel, result, carry, zero);

    // TEST 3: AND
    A = 4'b1010;
    B = 4'b1100;
    sel = 3'b010;
    #10;
    $display("%b  %b  %b    %b     %b      %b",
             A, B, sel, result, carry, zero);

    // TEST 4: OR
    A = 4'b1010;
    B = 4'b1100;
    sel = 3'b011;
    #10;
    $display("%b  %b  %b    %b     %b      %b",
             A, B, sel, result, carry, zero);

    // TEST 5: XOR
    A = 4'b1010;
    B = 4'b1100;
    sel = 3'b100;
    #10;
    $display("%b  %b  %b    %b     %b      %b",
             A, B, sel, result, carry, zero);

    // TEST 6: CARRY GENERATION
    A = 4'b1111;
    B = 4'b0001;
    sel = 3'b000;
    #10;
    $display("%b  %b  %b    %b     %b      %b",
             A, B, sel, result, carry, zero);

    // TEST 7: ZERO FLAG
    A = 4'b1010;
    B = 4'b1010;
    sel = 3'b100;
    #10;
    $display("%b  %b  %b    %b     %b      %b",
             A, B, sel, result, carry, zero);

    $display("-------------------------------------------");
    $display("       ALL TESTS COMPLETED");
    $display("-------------------------------------------");

    $finish;

end

endmodule
