module Program_Counter (input  areset, load, PCSrc, clk, input [31:0] ImmExt, output reg [31:0] PC, output [31:0] PCNext);

assign PCNext = (PCSrc) ? (PC + ImmExt) : (PC + 4);

always @(posedge clk or negedge areset) begin 

if(!areset) 
PC <= 0;
else // of if
PC <= (load) ? PCNext : PC; 
end // of always

endmodule
