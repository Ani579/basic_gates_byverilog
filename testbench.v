
module basic_gates_tb;

reg A, B;

wire AND_OUT, OR_OUT, NOT_OUT;
wire XOR_OUT, XNOR_OUT, NAND_OUT, NOR_OUT;

basic_gates uut (
    .A(A),
    .B(B),
    .AND_OUT(AND_OUT),
    .OR_OUT(OR_OUT),
    .NOT_OUT(NOT_OUT),
    .XOR_OUT(XOR_OUT),
    .XNOR_OUT(XNOR_OUT),
    .NAND_OUT(NAND_OUT),
    .NOR_OUT(NOR_OUT)
);

initial begin

    $display("A B | AND OR NOT XOR XNOR NAND NOR");

    $monitor("%b %b |  %b   %b  %b   %b   %b    %b   %b",
    A, B, AND_OUT, OR_OUT, NOT_OUT,
    XOR_OUT, XNOR_OUT, NAND_OUT, NOR_OUT);

    A=0; B=0; #10;
    A=0; B=1; #10;
    A=1; B=0; #10;
    A=1; B=1; #10;

    $finish;

end

endmodule
