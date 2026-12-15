module ablelog(input a,b,s,oe, output y);
	wire j,k,w,m;
	not#(5,7) n1(m,s);
	nandlog n2(b,s,j);
	nandlog n3(a,m,k);
	controller n4(k,j,oe,y);
endmodule
	
