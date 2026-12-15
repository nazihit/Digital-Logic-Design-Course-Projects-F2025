module testlog();
	logic aa=0,bb=0,ss=0,oee=0;
	wire yy1,yy2;
	ablelog1 t1(aa,bb,ss,oee,yy1);
	ablelog3 t2(aa,bb,ss,oee,yy2);
	initial begin
		#5 oee = 1'b1;
		#43 aa = 1'b1;
		#1001 oee = 1'b0;
		#107 bb = ~bb;
	end
	initial begin
		#101 ss = 1'b1;
		repeat(2)#71 ss = ~ss;
		#459 bb = ~bb;
		#73 ss = ~ss;
	end
endmodule
		
	
