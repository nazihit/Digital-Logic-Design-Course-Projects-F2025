module testMSRR8();
    reg [1:0] mode = 2'b00;
    reg clk = 0;
    reg Rst = 0;
    reg inZ = 0;
    reg sIn = 0;
    wire [7:0] Q;

    MSRR8 uut (
        .mode(mode),
        .clk(clk),
        .Rst(Rst),
        .inZ(inZ),
        .sIn(sIn),
        .Q(Q)
    );

    always #51 clk = ~clk;

    initial begin
        $display("Starting MSRR8 testbench...");
        #5 Rst = 0;  
        #30 Rst = 1;   

        #51 inZ = 0;   
        #73 inZ = 1;   

        #41 mode = 2'b00;

        #40 mode = 2'b01;
        #10 sIn = 1'b1; 
        #80 sIn = 1'b0;
        #10 mode = 2'b10;

        #53 mode = 2'b11;
        #40 sIn = 1'b1;

        #67 mode = 2'b01;
        #91 mode = 2'b11;
	#73 Rst = 0; 

        #100 $finish;
    end

    initial begin
        $monitor("Time=%0t | mode=%b | Rst=%b | inZ=%b | sIn=%b | Q=%b", 
                  $time, mode, Rst, inZ, sIn, Q);
    end

endmodule

