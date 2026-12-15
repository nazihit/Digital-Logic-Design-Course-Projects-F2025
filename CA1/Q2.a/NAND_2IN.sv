module nandlog(input a,b, output w);
	supply1 VDD; 
	supply0 GND;
	wire j;
	pmos#(5,6,7)T1(w,VDD,a), T2(w,VDD,b);
	nmos#(3,4,5)T3(w,j,a), T4(j,GND,b);
endmodule 

