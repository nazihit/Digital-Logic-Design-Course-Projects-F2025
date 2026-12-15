module testlog();
	logic aa=0,bb=0,ss=0,ee=0;
	wire yy1, yy2;
	ablelog t1(aa,bb,ss,ee,yy1);
	assignlog t2(aa,bb,ss,ee,yy2);
	initial begin
		#5 ee = 1'b1;
		#100 aa = 1'b1;
		#1459 bb = ~bb;
	end
	initial begin
		#301 ss = 1'b1;
		repeat(2)#203 ss = ~ss;
		#307 bb = ~bb;
		#101 ss = 1'b0;
	end
endmodule
	
	