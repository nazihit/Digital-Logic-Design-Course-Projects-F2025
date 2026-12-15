`timescale 1ns/1ps
module mealy_vs_moore();

  reg clk = 0;
  reg rst = 0;
  reg j   = 0;
  wire  wmoore,wmealy;

  moore10110 m1(clk, rst, j, wmoore);
  mealy10110 m2(clk, rst, j, wmealy);

  initial begin
    repeat (35) begin
      #51 clk = ~clk;
    end
  end

  initial begin
    #13 rst = 1;
    #13 rst = 0;

    #49 j = 0;
    #51 j = 1;
    #101 j = 0;

    #101 j = 1;
    #51 j = 0;
    #51 j = 1;
    #101 j = 0;  

    #51 j = 1;
    #51 j = 0;
    #51 j = 1;
    #51 j = 0;   
    #101 j = 1;
    #101 j = 0;   

    #101 j = 1;
    #51 j = 0;
    #51 j = 1;
    #101 j = 0;  
    #13 j = 1; 
    #13 j = 0;   

    #101 rst = 1;

    #33;
  end

endmodule

