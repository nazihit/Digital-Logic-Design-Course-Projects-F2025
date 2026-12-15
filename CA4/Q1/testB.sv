module testLatch();
    logic cc=0,dd=0,rr=0;
    wire QQ,QQb;
    DLatch t1(dd,cc,rr,QQ,QQb);
    
    initial begin
	#13 rr = 1'b0;
        #13 rr = 1'b1;

        #13 cc = 1'b0;
        #13 dd = 1'b1;
        #13 dd = 1'b0;
        #13 dd = 1'b1;

        #13 cc = 1'b1;
        #13 dd = 1'b0;
        #13 dd = 1'b1;
        #13 dd = 1'b0;

        #13 cc = 1'b0;
        #13 dd = 1'b1;
        #13 dd = 1'b0;

        #13 dd = 1'b1;
	#13 rr = 1'b0;
        #13 rr = 1'b1;

        #13 cc = 1'b1;
        #13 rr = 1'b0;
        #13 rr = 1'b1;

        #13 dd = 1'b1;
        #13 dd = 1'b0;
        #13 dd = 1'b1;
        #13 dd = 1'b0;
    end
endmodule
	
	