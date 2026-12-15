module contprim(input a,b,c, output w);
	wire j;
	nand#0 n1(j,a,b);
	bufif1#(15,14,12) n2(w,j,c);
endmodule