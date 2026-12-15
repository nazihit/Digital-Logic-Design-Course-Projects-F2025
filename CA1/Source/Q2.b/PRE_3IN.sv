module premtivlog(input a,b,c, output w);
	nand#(15,12) n(w,a,b,c);
endmodule
