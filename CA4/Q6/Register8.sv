module MSRR8(input[1:0]mode,clk,Rst,inZ,sIn, output[7:0]Q);
    wire [7:0]d_latch;
    wire Q0_old;
    assign Q0_old = Q[0];

    genvar i;
    generate
	for(i=0; i<8; i=i+1)begin : gen_d_latch
	    assign d_latch[i] = (mode == 2'b00)?Q[i]:
                                (mode == 2'b01)?(i==7 ? 1'b0:Q[i+1]):
                                (mode == 2'b10)?(i==7 ? Q0_old:Q[i+1]):
                                (mode == 2'b11)?((i<6)?Q[i+2]:sIn):1'b0;
        end
    endgenerate
    generate
	for(i=0; i<8; i=i+1)begin : d_latch_array
            DLatch l(.D(d_latch[i]),
                .CLK(clk),
                .Res(Rst),
                .inZ(inZ),
                .Q(Q[i]),
                .Q_bar());
        end
    endgenerate
endmodule
