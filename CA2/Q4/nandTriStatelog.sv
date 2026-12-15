module controller(input a,b,c, output w);
	supply1 VDD;
	supply0 GND;
	wire m,l,j,k;
	not#(5,7) n(m,c);
	pmos#(5,6,7)T1(l,VDD,a), T2(l,VDD,b), T3(w,l,m);
	nmos#(3,4,5)T4(w,k,c), T5(k,j,b), T6(j,GND,a);
endmodule
