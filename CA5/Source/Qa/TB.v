`timescale 1ns/1ps
module test_moore10110();

  reg clk = 0;
  reg rst = 0;
  reg j   = 0;
  wire  wpre,wpost;

  moore10110 m1(clk, rst, j, wpre);
  moore10110post m2(clk, rst, j, wpost);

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
    #101 j = 0;   
    #51 j = 1;
    #101 j = 0;   

    #51 j = 0;
    #101 j = 1;
    #51 j = 0;
    #51 j = 1;
    #101 j = 0;   

    #51 rst = 1;

    #33;
  end

endmodule
