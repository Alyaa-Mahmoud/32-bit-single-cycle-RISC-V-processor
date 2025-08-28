module Data_mem
(
    input clk , we,
    input [31:0] A,
    input [31:0] WD,
    output [31:0] RD
);
reg[31:0] mem[63:0];

always @(posedge clk) begin
  if(we)
  mem[A[31:2]] <= WD;
end
assign RD = mem[A[31:2]];
endmodule 