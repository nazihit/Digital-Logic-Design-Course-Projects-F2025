module DFF(input D,clk,Rst,inZ,output logic Q,Q_bar);
    always@(negedge clk, negedge Rst)begin
	if(Rst == 1'b0) Q<=1'b0;
        else if(inZ == 1'b1) Q<=1'b0;
        else Q<=D;
    end
    assign Q_bar = ~Q;
endmodule
