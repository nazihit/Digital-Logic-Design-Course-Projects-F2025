module nandbench();
	logic aa=0, bb=0, cc=0;
	wire ww1,ww2;
	nandlog n1(aa,bb,cc,ww1);
	premtivlog n2(aa,bb,cc,ww2);
	initial begin 
		#53 aa = 1'b1; 
		repeat(3)#161 aa = ~aa;
	end
	initial begin
		#81 bb = 1'b1;
		#37 bb = 1'b0;
		#41 bb = 1'b1;
		repeat(5)#305 bb = ~bb;
	end
	initial begin
		#444 aa = 1'b1;
		#3 cc = 1'b1;
	end
	initial begin
		#17 cc = 1'b1;
		#491 $stop;
	end
endmodule
