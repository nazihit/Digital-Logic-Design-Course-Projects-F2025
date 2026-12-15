module nandlog(input a,b,c, output w);
	supply1 VDD;
	supply0 GND;
	wire j,k;
	pmos#(5,6,7)T1(w,VDD,a), T2(w,VDD,b), T3(w,VDD,c);
	nmos#(3,4,5)T4(w,k,a), T5(k,j,c), T6(j,GND,b);
endmodule

