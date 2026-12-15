module DFFp(input D,clk,Res,inZ, output Q,Q_bar);
    wire m,j,k,l; 
    not#6 n1(m,inZ);
    not#6 n2(k,clk);
    DLatch d1(D,clk,Res,m,j,l);
    DLatch d2(j,k,Res,1'b1,Q,Q_bar);
endmodule
