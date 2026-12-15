module DLatch(input D,CLK,Res, output Q,Q_bar);
    wire j,k;
    nand n1(j,D,CLK);
    nand n2(k,j,CLK);
    nand n3(Q,j,Q_bar);
    nand n4(Q_bar,k,Res,Q);
endmodule
