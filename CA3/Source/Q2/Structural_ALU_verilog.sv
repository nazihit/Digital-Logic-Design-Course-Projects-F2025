`timescale 1ns/1ns
module structural_alu(input signed[15:0] inA,inB, input[2:0] opc, input inC, output logic[15:0] outW, output zer,neg);
	
  	logic [15:0] multiple_result;
	assign multiple_result = ((opc == 3'b110) ? ~inA : inA) +
		                       ((opc == 3'b001 || opc == 3'b110) ? 16'b0 : (opc == 3'b000) ? inB : {inB[15], inB[15:1]}) +
 				       ((opc == 3'b001) ? 1'b1 : (opc == 3'b000) ? inC : 1'b0);

	assign outW =
        	(opc == 3'd0) ? multiple_result :
        	(opc == 3'd1) ? multiple_result :
        	(opc == 3'd2) ? ((inA > inB) ? inA : inB) :
        	(opc == 3'd3) ? multiple_result :
        	(opc == 3'd4) ? (inA & inB) :
        	(opc == 3'd5) ? (inA | inB) :
        	(opc == 3'd6) ? multiple_result :
                        	16'b0;

	assign neg = outW[15];
	assign zer = ~|outW;

endmodule
