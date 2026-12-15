module ablelog(input a,b,s,e, output y);
	wire j,k,w,m,n;
	not#(5,7) n1(m,s);
	nandlog n2(b,s,j);
	nandlog n3(a,m,k);
	nandlog n4(j,k,w);
	nandlog n5(e,w,n);
	not#(5,7) n6(y,n);
endmodule
	
	
