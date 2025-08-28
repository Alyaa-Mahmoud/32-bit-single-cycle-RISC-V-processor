 module instr_mem
 (
    input [31:0] A,
    output [31:0] RD
 );
 reg [31:0] mem [63:0];
 assign RD = mem[A[31:2]];

 initial begin
   $readmemh("program.txt", mem);
 end
 endmodule
 