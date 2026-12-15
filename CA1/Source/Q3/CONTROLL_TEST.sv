module contbench();
	logic aa = 1, bb = 1, cc = 0;
	wire ww;
	controller n(aa,bb,cc,ww);
	initial begin 
		#7 cc = 1'b1;
		#17 aa = 1'b0;		
	end
	initial begin 
		#61 aa = 1'b1;
	end
	initial begin 
		#101 cc = 1'b1;
	end
	initial begin
		repeat(3)#167 aa = ~aa;
		#201 cc = 1'b0;
		#257 bb = 1'b0;
	end
endmodule

	
	
