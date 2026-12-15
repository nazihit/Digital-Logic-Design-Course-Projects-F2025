module premtivlog(input a,b, output w);
	nand#(10,8) n(w,a,b);
endmodule
