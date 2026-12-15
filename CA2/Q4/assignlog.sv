module assignlog(input a,b,s,oe, output y);
	assign#(28,31) y = oe ? (a&~s)|(b&s) : 1'bZ;
endmodule
