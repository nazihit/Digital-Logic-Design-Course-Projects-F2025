`timescale 1ns/1ns
module final_alu_TB();

	logic [15:0] inAA = 0, inBB = 0;
  	logic inCC = 0;
 	logic [2:0] oopc = 7;
  	wire [15:0] outWW_preBehave, outWW_postBehave, outWW_preStruct, outWW_postStruct;
  	wire zzer_preBehave, zzer_postBehave, zzer_preStruct, zzer_postStruct;
 	wire nneg_preBehave, nneg_postBehave, nneg_preStruct, nneg_postStruct;
  	int opc_counter;

	behavior_alu t1 (
      		.inA (inAA),
      		.inB (inBB),
      		.inC (inCC),
      		.opc (oopc),
      		.outW(outWW_preBehave),
      		.zer (zzer_preBehave),
      		.neg (nneg_preBehave)
 	);	
	behavior_alu_synth t2 (
      		.inA (inAA),
      		.inB (inBB),
      		.inC (inCC),
      		.opc (oopc),
      		.outW(outWW_postBehave),
      		.zer (zzer_postBehave),
      		.neg (nneg_postBehave)
  	);
  	structural_alu t3 (
      		.inA (inAA),
      		.inB (inBB),
      		.inC (inCC),
      		.opc (oopc),
      		.outW(outWW_preStruct),
      		.zer (zzer_preStruct),
      		.neg (nneg_preStruct)
 	);	
	structural_alu_synth t4 (
      		.inA (inAA),
      		.inB (inBB),
      		.inC (inCC),
      		.opc (oopc),
      		.outW(outWW_postStruct),
      		.zer (zzer_postStruct),
      		.neg (nneg_postStruct)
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
