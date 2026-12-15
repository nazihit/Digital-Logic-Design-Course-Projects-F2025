`timescale 1ns/1ns
module structural_alu_TB();

	logic [15:0] inAA = 0, inBB = 0;
  	logic inCC = 0;
 	logic [2:0] oopc = 7;
  	wire [15:0] outWW, outWW_synth;
  	wire zzer, nneg, zzer_synth, nneg_synth;
  	int opc_counter;

  	structural_alu t1 (
      		.inA (inAA),
      		.inB (inBB),
      		.inC (inCC),
      		.opc (oopc),
      		.outW(outWW),
      		.zer (zzer),
      		.neg (nneg)
 	);	
	structural_alu_synth t2 (
      		.inA (inAA),
      		.inB (inBB),
      		.inC (inCC),
      		.opc (oopc),
      		.outW(outWW_synth),
      		.zer (zzer_synth),
      		.neg (nneg_synth)
  	);
 
  	initial begin
    		for (opc_counter = 0; opc_counter < 8; opc_counter = opc_counter + 1) begin
      			oopc = opc_counter;
      			repeat (5) begin
        			#51 inAA = $random;
        			#51 inBB = $random;
        			#51 inCC = $random;
        			#67;
     		 	end
 	   	end
  	end
endmodule
