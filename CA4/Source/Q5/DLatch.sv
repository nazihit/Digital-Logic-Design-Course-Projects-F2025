module DLatch(input D,CLK,Res,inZ, output Q,Q_bar);
    wire j,k,l;
    and#14 a1(l,D,inZ);
    nand#8 n1(j,l,CLK);
    nand#8 n2(k,j,CLK);
    nand#8 n3(Q,j,Q_bar);
    nand#12 n4(Q_bar,k,Res,Q);
endmodule
