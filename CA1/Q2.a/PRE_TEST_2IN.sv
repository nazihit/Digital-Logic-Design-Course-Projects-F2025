module nandbench();
	logic aa=0, bb=0;
	wire ww1, ww2;
	nandlog n1(aa,bb,ww1);
	premtivlog n2(aa,bb,ww2);
	initial begin 
		#17 aa = 1'b1; 
		repeat(3)#33 bb = ~bb;
	end
	initial begin
		#61 bb = 1'b1;
		repeat(5)#101 aa = ~aa;
	end
	initial begin
		#167 aa = 1'b1;
	end
	initial begin
		#301 $stop;
	end
endmodule
