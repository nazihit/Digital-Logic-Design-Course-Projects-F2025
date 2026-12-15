module testLatch();
    logic cc=0,dd=0,rr=0,zz=1;
    wire QQ,QQb;
    DLatch t1(dd,cc,rr,zz,QQ,QQb);
    
    initial begin
	#41 rr = 1'b0;
        #41 rr = 1'b1;

        #41 cc = 1'b0;
        #41 dd = 1'b1;
        #41 dd = 1'b0;
        #41 dd = 1'b1;
	#41 zz = 1'b0;
	#71 zz = 1'b1;

        #71 cc = 1'b1;
        #41 dd = 1'b0;
        #41 dd = 1'b1;
        #41 dd = 1'b0;

        #41 cc = 1'b0;
        #41 dd = 1'b1;
        #41 dd = 1'b0;

        #41 dd = 1'b1;
	#41 rr = 1'b0;
        #41 rr = 1'b1;

        #41 cc = 1'b1;
        #41 rr = 1'b0;
        #41 rr = 1'b1;

        #41 dd = 1'b1;
        #41 zz = 1'b0;
        #71 dd = 1'b1;
        #41 dd = 1'b0;
    end
endmodule
	
	
