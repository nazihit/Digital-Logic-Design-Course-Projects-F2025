`timescale 1ns/1ns
module behavior_alu(input signed[15:0] inA,inB, input[2:0] opc, input inC, output logic[15:0] outW, output zer,neg);
	
	always@ (inA,inB,opc,inC) begin 
		outW = 16'b0;
		case(opc)
			0: outW = inA + inB + inC;
			1: outW = inA + 1'b1;
			2: outW = inA > inB ? inA : inB;
			3: outW = inA + (inB >>> 1'b1);
			4: outW = inA & inB;
			5: outW = inA | inB;
			6: outW = ~inA;
			7: outW = 0;
			default: outW = 0; 
		endcase
	end

	assign neg = outW[15];
	assign zer = ~|outW;

endmodule
