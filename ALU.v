module ALU (input [31:0] A, B, input [2:0]opcode, output reg Zero, sign_flag, output reg [31:0] ALU_result);

always @(*) begin // always 1

// Output Initialization
Zero = 0;
sign_flag = 0;
ALU_result = 0;

case(opcode) 
3'b000: ALU_result = A + B; 
3'b001: ALU_result = A << B; 
3'b010: ALU_result = A - B; 
3'b100: ALU_result = A ^ B; 
3'b101: ALU_result = A >> B; 
3'b110: ALU_result = A || B; 
3'b111: ALU_result = A && B; 
default: ALU_result = 0; 
endcase 
end // of always 1

always @(ALU_result) begin // always 2

Zero = (ALU_result) ? 0 : 1;
sign_flag = ALU_result[31];

end // of always 2
endmodule
