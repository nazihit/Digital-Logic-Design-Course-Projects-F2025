module assignlog(input a,b,s,e, output y);
	assign#(36,42) y = e ? (a&~s)|(b&s) : 1'b0;
endmodule
