module Register_File #(parameter width = 32, depth = 32) 
(input clk, reset, WE3, input [4:0] A1, A2, A3, input [width-1:0] WD3 ,output [width-1:0] RD1, RD2);

reg [width-1:0] mem [0:depth-1];
assign RD1 = mem[A1];
assign RD2 = mem[A2];
integer i;

always @(posedge clk or negedge reset) begin

if(!reset) begin // if 1
for (i = 0; i < depth; i = i + 1) begin
mem[i] <= 0;
end // of for
end // of if 1
else if(WE3)
mem[A3] <= WD3;
end // of always

endmodule

