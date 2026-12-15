module testDFF();
    logic cc = 0, dd = 0, rr = 0, zz = 0;
    wire QQ, QQb;

    DFF t1(dd, cc, rr, zz, QQ, QQb);

    initial begin
        #41 rr = 1'b0;
        #41 rr = 1'b1;

        #41 cc = 1'b0;
        #41 dd = 1'b1;
        #41 dd = 1'b0;
        #41 dd = 1'b1;
        #41 zz = 1'b1;
        #71 zz = 1'b0;

        #71 cc = 1'b1;
        #41 dd = 1'b0;
        #41 dd = 1'b1;

        #41 cc = 1'b0;
        #41 dd = 1'b0;
        #97 cc = 1'b1;

        #97 cc = 1'b0;
        #41 dd = 1'b0;

        #41 dd = 1'b1;
        #41 rr = 1'b0;
        #41 rr = 1'b1;

        #41 cc = 1'b1;
        #41 rr = 1'b0;
        #41 rr = 1'b1;

        #41 dd = 1'b1;
        #41 zz = 1'b1;
        #71 dd = 1'b1;
        #41 dd = 1'b0;
    end
endmodule

